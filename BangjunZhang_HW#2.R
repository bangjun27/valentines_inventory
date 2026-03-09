library(tidyverse)
library(plotly)
v <- read_csv("historical_spending.csv", show_col_types = FALSE)
cats <- v %>%
  pivot_longer(c(Candy, Flowers, Jewelry, GreetingCards, EveningOut, Clothing, GiftCards),
               names_to = "Category", values_to = "Spending") %>%
  mutate(Panel = "Category Spending")
total <- v %>%
  transmute(Year, Category = "PerPerson", Spending = PerPerson, Panel = "Total Spending per Person")
plot_data <- bind_rows(cats, total)
p <- ggplot(plot_data, aes(Year, Spending, color = Category)) +
  geom_line(linewidth = 1) +
  geom_point(size = 2) +
  facet_wrap(~Panel, scales = "free_y", ncol = 1) +
  labs(title = "Valentine's Day Spending Trends for Inventory Planning",
       x = "Year", y = "Average Spending (USD)", color = "Category") +
  scale_x_continuous(breaks = seq(2010, 2022, by = 2)) +
  theme_minimal(base_size = 12)
ggplotly(p)
ggsave("myplot.png", p, width = 10, height = 7, dpi = 300)
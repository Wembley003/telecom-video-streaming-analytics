#!/usr/bin/env python3
"""Reproducible Python EDA & KPI pipeline for Telecom Video Streaming Consumption."""
import pandas as pd

df = pd.read_csv("data/video_consumption_clean.csv")
print(f"Total Events:      {len(df):,}")
print(f"Unique Customers:  {df['CUSTOMER_ID'].nunique():,}")
print(f"Total Watch Hours: {df['SCREENTIME'].sum() / 3600.0:,.1f} hrs")
print("\nTop 5 Genres (Hours):")
print((df.groupby("GENRE")["SCREENTIME"].sum() / 3600.0).sort_values(ascending=False).head(5).round(1))
print("\nDevice Share (% Events):")
print((df["DEVICE"].value_counts(normalize=True) * 100).round(2))
print("\nTop 5 Regions (Hours):")
print((df.groupby("REGION")["SCREENTIME"].sum() / 3600.0).sort_values(ascending=False).head(5).round(1))

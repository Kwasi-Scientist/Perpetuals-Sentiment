def main() -> None:
    dune_key = os.getenv("DUNE_API_KEY")
    app_env = os.getenv("APP_ENV", "dev")

    print(f"APP_ENV={app_env}")
    print(f"DUNE_API_KEY set? {'yes ' if dune_key else 'no'}")

if __name__ == "__main__":   
    main()
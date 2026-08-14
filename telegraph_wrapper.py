import json
import requests

def format_for_telegraph(node_api_url="http://127.0.0.1:8000/api/data"):
    # Отримуємо дані з нашої ноди
    res = requests.get(node_api_url).json()
    
    # Формуємо Telegraph Miner Output
    telegraph_payload = {
        "protocol": "telegraph-v1",
        "miner_id": res["node_address"],
        "service": "solar-depin-telemetry",
        "ground_truth": {
            "power_kw": res["metrics"]["current_power_kw"],
            "irradiance_wm2": res["metrics"]["solar_irradiance_wm2"],
            "cloud_cover_pct": res["metrics"]["cloud_cover_pct"],
            "timestamp": res["timestamp"]
        },
        "verification": {
            "type": res["proof_of_yield"]["hash_algorithm"],
            "payload": res["proof_of_yield"]["payload"],
            "signature": res["proof_of_yield"]["signature"]
        }
    }
    return telegraph_payload

if __name__ == "__main__":
    print(json.dumps(format_for_telegraph(), indent=2))

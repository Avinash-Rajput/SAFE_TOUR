"""
SafeTour Data Pipeline Orchestrator
Phase 3 will implement: scraper → extractor → classifier → scorer → publisher
"""
import logging
from dotenv import load_dotenv

load_dotenv()
logging.basicConfig(level=logging.INFO, format="%(asctime)s [%(levelname)s] %(message)s")
logger = logging.getLogger(__name__)


def run():
    logger.info("SafeTour pipeline started — full implementation in Phase 3")
    # TODO P3-001: scraper.py
    # TODO P3-002: extractor.py (LLM)
    # TODO P3-003: classifier.py (geocode + dedup)
    # TODO P3-004: scorer.py
    # TODO P3-005: publisher.py (Supabase upload)
    logger.info("Pipeline complete (placeholder)")


if __name__ == "__main__":
    run()

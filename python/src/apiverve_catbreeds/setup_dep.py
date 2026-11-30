from setuptools import setup, find_packages

setup(
    name='apiverve_catbreeds',
    version='1.2.7',
    packages=find_packages(),
    include_package_data=True,
    install_requires=[
        'requests',
        'setuptools'
    ],
    description='Cat Breeds returns breed records by name or alternate name, or filtered by country of origin, size, coat type and lower-allergen status. Every plan gets the breed name, other names, origin, registry status, size, coat, wild ancestry and parent breeds. Paid plans add weight and lifespan ranges, temperament traits, 1-5 ratings for energy, grooming, shedding, voice and affection, the lower-allergen flag and a short description. Covers 94 breeds.',
    author='APIVerve',
    author_email='hello@apiverve.com',
    url='https://apiverve.com/marketplace/catbreeds?utm_source=pypi&utm_medium=referral&utm_content=homepage',
    classifiers=[
        'Programming Language :: Python :: 3',
        'Operating System :: OS Independent',
    ],
    python_requires='>=3.6',
)

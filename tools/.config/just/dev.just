set quiet
set ignore-comments
set allow-duplicate-recipes
set no-cd

[default]
_root:
    just -l -u

turbo:
    -pnpm dlx create-turbo@latest . \
        -m pnpm --skip-install --no-git

next:
    -pnpm create next-app@latest . \
        --src-dir --ts --use-pnpm --disable-git --no-linter --yes --skip-install


[arg('template', pattern='^(react-ts|vanilla-ts)$')]
vite template:
    -pnpm create vite . -t={{ template }} --no-eslint --no-immediate --no-devtools

vanilla: (vite 'vanilla-ts')
react: (vite 'react-ts')

uv *opt:
    -uv init --vcs=none --app {{opt}} .

uvbare: (uv '--bare')

clear:
    -fd -IH --type d --prune node_modules -x rm -rf

import type { NextConfig } from 'next';

const nextConfig: NextConfig = {
  output: 'standalone',

  images: {
    remotePatterns: [
      {
        protocol: 'https',
        hostname: 'jrb2-distro.s3.us-east-2.amazonaws.com',
        pathname: '/verischema/**',
      },
    ],
  },
};

export default nextConfig;
 
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D733606A690
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:06:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rR7UJMFL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C4E0F10EC00;
	Wed,  9 Dec 2026 16:06:49 +0000 (UTC)
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com
 [209.85.128.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8DD47112408
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:06:42 +0000 (UTC)
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bc0b273d2dso8012815e9.3
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 08:06:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796832401; x=1797437201; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-disposition:content-type
 :mime-version:references:in-reply-to:message-id:date:subject:cc:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=xeH5fvTGzpBLA+0epe2KTS7fRC4CntcJC8XW6aZOnIc=;
 b=rR7UJMFLnmRHz+mCIg1BLKhbjaNawpgV9bGxqku2KgirAZxOQGXXYpp4aaall+ufEa
 V68WtuCEZSL4+fgqEZRU9EOz8DE63DDcjZgnutJDsX4Qy39n7C4jgMSxurUPq30C1qQH
 ULpeD5RyVzn5zT6lzt+NQd5Yb4c+W5+K2hSX2ULJcV6TbPBztlCw0Y07Xm7IXKJ8OFVB
 Bd3CL+ZLlmbobIJYFDat/uT7bcpP2XcKVZeWdBk605YR/KzITZ+6yogTt8mkAa/iI6ka
 3YeF2zpijITCwuPviIjnBnELYP8jk/e6PzpjcaAIU0W6J1GJwFX9KSoR7Aa1VmkNOt/0
 0rnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796832401; x=1797437201;
 h=content-transfer-encoding:content-disposition:content-type
 :mime-version:references:in-reply-to:message-id:date:subject:cc:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=xeH5fvTGzpBLA+0epe2KTS7fRC4CntcJC8XW6aZOnIc=;
 b=YPS7GYJQ5nP53/Vi80E4f+5EosBbc1fAaqx7LxH3GoDB5pGgPt+baoHtAFPIuO0938
 sKnyVRIkP2/y9R+QvKVo2hu3AWaI9BmsqijSlkbKzPMnW2PNcr82loxtyKZp2TMBtN/B
 Fiy5USjHNCNhQmPCesJd6Rw24jw/yOppvu2paVXx2VdlgWmxK/5NqLaLG9Xp9RlCXpiJ
 IZJeTY++oTSjAGiM2ONoFVw9YZfBrtbT6kVExmIrK7gEXmFHdVN2B5yKZNVN0XWvw7rE
 MKc6yoMcJ6djpYUydCPjc15xLOZ6g73I135+8A/c5sWSYdpeJia2L7QMGNdbC/Vt2+o5
 okZA==
X-Gm-Message-State: APuU4Z8PxWX8Xh9jEnnvQ/6/PgeP2hU6bmtUmv+fMDjfKRq/vx+IU0xT
 Qwa72T5WjpnG/2tcsr8zZM4yyrIRqiSADaVl+yBhNfEM9v3t7xOLWHHf
X-Gm-Gg: AZFdTZdtxItzBcxMRDyTLpeklqq839FJOkf/T8/NYTr1yZ9t1TFTuzhgKtaJw+pxbIT
 1/OymNaNhT6t8fHfo2Zw9kcXgirfbjKOxdp6rMF2HFvMuELUbstdJNbE45eR3bzl2Z5MBtMfdmU
 FEKOx0rDUbToErjycAi7cfCdKuKB1nOSupREQO7wp2QJGVkYPDZodyn3opnJsY4WpsmZfxBzIi/
 w+JGBW5fPxd72OOaKJV+jtBAtIwgyEx1mdxIiLmjejcjDoabZepSd9PAda1zQ9z807djauLbuu0
 0+bt3pxP6P/IEl2My9jiirGWuANL8aKQRUiarT1pjK6VeMZMrLH2LC2llZ6SZsNyVBIqve+1X+c
 lNPxhUgKUYMILBHMf1dJizv7i0fyGnUODAG/rX7Kd24lIIIgyKqW5cbW+QAH7dqDYkelGBzPfMV
 AQKQoS0hPfIpYOdhoGpDmde3qbXsp5tPaCkGJV09sakc3n/NacoH1pKezMDnk+ilH5zZQg2T9Ln
 Z0EOpHJ5I0CyXoiKS6WCyw2v2zvx8afSPIJTNINJhCUsJXgcYhVlHqQwhEMmL1Kq4CgemZEZ7do
 m9eauzmc4B9x813rP77UROlqzJRwNY4=
X-Received: by 2002:a05:600c:3e12:b0:4a5:e6fd:65e5 with SMTP id
 5b1f17b1804b1-4bc0ed65ec2mr59705875e9.31.1796832400875; 
 Wed, 09 Dec 2026 08:06:40 -0800 (PST)
Received: from ArchOarora ([95.179.249.152]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e027be5af2sm5655166f8f.18.2026.12.09.08.06.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 08:06:40 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Robert Mader <robert.mader@collabora.com>
Cc: dri-devel@lists.freedesktop.org,
 Pekka Paalanen <pekka.paalanen@collabora.com>,
 Harry Wentland <harry.wentland@amd.com>, Melissa Wen <mwen@igalia.com>,
 Sebastian Wick <sebastian.wick@redhat.com>,
 Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Leandro Ribeiro <leandro.ribeiro@collabora.com>,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/4] drm/vkms: Fix inverse lut naming scheme in script
Date: Wed,  9 Dec 2026 17:06:31 +0100
Message-ID: <axl8ccuBS-tHymkQ@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204145427.221618-2-robert.mader@collabora.com>
References: <20261204145427.221618-1-robert.mader@collabora.com>
 <20261204145427.221618-2-robert.mader@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 03:53:40PM +0100, Robert Mader wrote:
> We went with in srgb_inv instead of inv_srgb in commit 3c7c3c12dfc7
> ("drm/vkms: replace uniform sRGB LUT and its inverse with optimal ones")
> thus adopt the script to reflect that.
> 
> Fixes: e64f6256cd12 ("drm/vkms: add script to create optimized LUTs for color curves")
> Signed-off-by: Robert Mader <robert.mader@collabora.com>
> ---
>  .../gpu/drm/vkms/scripts/color-curve-lut.py   | 22 +++++++++----------
>  1 file changed, 11 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/gpu/drm/vkms/scripts/color-curve-lut.py b/drivers/gpu/drm/vkms/scripts/color-curve-lut.py
> index c8f13643bdb7..6a1fa804d16f 100644
> --- a/drivers/gpu/drm/vkms/scripts/color-curve-lut.py
> +++ b/drivers/gpu/drm/vkms/scripts/color-curve-lut.py
> @@ -371,7 +371,7 @@ class Functions:
>          return pow(x, 2.2)
>  
>      @staticmethod
> -    def inv_pow22(x):
> +    def pow22_inv(x):
>          return pow(x, 1.0 / 2.2)
>  
>      @staticmethod
> @@ -381,7 +381,7 @@ class Functions:
>          return pow(((x + 0.055) / 1.055), 2.4)
>  
>      @staticmethod
> -    def inv_srgb(x):
> +    def srgb_inv(x):
>          if x <= 0.0031308:
>              return 12.92 * x
>          return 1.055 * pow(x, (1.0 / 2.4)) - 0.055
> @@ -397,7 +397,7 @@ class Functions:
>          return pow(max(aux - c1, 0.0) / (c2 - c3 * aux), m1_inv)
>  
>      @staticmethod
> -    def inv_pq(x):
> +    def pq_inv(x):
>          m1 = 0.1593017578125
>          m2 = 78.84375
>          c1 = 0.8359375
> @@ -414,7 +414,7 @@ class Functions:
>          return a * (pow(x, 0.45)) - (a - 1.0)
>  
>      @staticmethod
> -    def inv_bt2020_oetf(x):
> +    def bt2020_oetf_inv(x):
>          a = 1.0993
>          if x < 0.081:
>              return x / 4.5
> @@ -472,7 +472,7 @@ def print_help_and_quit(function_table):
>      print("Possible function names are:")
>      for func in function_table.keys():
>          print(f"  {func}")
> -        print(f"  inv_{func}")
> +        print(f"  {func}_inv")
>      sys.exit(1)
>  
>  
> @@ -491,8 +491,8 @@ def parse_cli_params(args, function_table):
>          plot = True
>  
>      func_str = args[1]
> -    use_inverse = func_str.startswith("inv_")
> -    base_func_str = func_str[4:] if use_inverse else func_str
> +    use_inverse = func_str.endswith("_inv")
> +    base_func_str = func_str[:-4] if use_inverse else func_str
>  
>      func_pair = function_table.get(base_func_str)
>      if func_pair is None:
> @@ -517,10 +517,10 @@ def parse_cli_params(args, function_table):
>  
>  def main(args):
>      function_table = {
> -        "srgb": (Functions.srgb, Functions.inv_srgb),
> -        "pow22": (Functions.pow22, Functions.inv_pow22),
> -        "pq": (Functions.pq, Functions.inv_pq),
> -        "bt2020_oetf": (Functions.bt2020_oetf, Functions.inv_bt2020_oetf),
> +        "srgb": (Functions.srgb, Functions.srgb_inv),
> +        "pow22": (Functions.pow22, Functions.pow22_inv),
> +        "pq": (Functions.pq, Functions.pq_inv),
> +        "bt2020_oetf": (Functions.bt2020_oetf, Functions.bt2020_oetf_inv),
>      }
>  
>      func_str, func_pair, lut_size, plot = parse_cli_params(args, function_table)
> -- 
> 2.56.1
> 

Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>

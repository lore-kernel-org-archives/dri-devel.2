Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DFB9606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:17:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=haDy90kd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B83601125F5;
	Thu,  3 Dec 2026 10:17:34 +0000 (UTC)
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com
 [209.85.221.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0B2941125DC
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:17:27 +0000 (UTC)
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4c84abcb549so3006529f8f.1
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 02:17:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796293045; x=1796897845; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=72JP7cY19emxrwYXhtWpcoenjfwClC7atPZhRwsUMKI=;
 b=haDy90kdLZBpjZgNLXTYH4fJdGPqhNk5+5AuBn2cfUh3XI8NYWTF/sNrsYCNd/koIM
 1adfDBzz2CS8Gt70nEa7mBVg3LkdCUBOuNIvqlLKqPtHxSxzKNkDqceWky/bFZpkHje+
 SZt1K59s48p+6/86esU/r4detIOBllmwvCKxV1EQFBsnydpLYHk7+m8QGKXswK9VsyDt
 3pryHYe12zUaT4JDWgQUv757JaQKWbK94Dd170OqsMbnzvAIECBQszdN+D9IArMAABKF
 p1Uo/3ibx4U51q+PLTWp6K9xIno96E9ZziWFN0NNf6JZrbJGMU2vSpmMDdIsdzHRdiay
 ugOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796293045; x=1796897845;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=72JP7cY19emxrwYXhtWpcoenjfwClC7atPZhRwsUMKI=;
 b=zR/Qex8FP3qYlFeJRfgtNRzw/aYdMxhooInvvnG4HyN40PStjdSTxGPJawHlK1MRwo
 B71n1Fvfe/3RkwHa5C32Bg+/I01tyF2vnk0mKE8eMxKY2OWeUsj/OrTVuwLG+JwLgS4P
 BVOteed8vS24S2vT/+E/uXu383pjrb+VeTUupvmbFkRiD81cH0NLsEA9DWg6ra0AVaz5
 kgGpuB+00gCLu4PtphF1vak4m7jHb/iUYWrs01ihkm2c5roXD5VMtFMW9Fm0CJ32ZOJq
 m5UkieMccnHvrTmWmjs7/I0fbr1Dv6KW3zeSF5OjAXSvfcnRYaDtlO8sLIjgjDjmoM72
 Esdg==
X-Forwarded-Encrypted: i=1;
 AL+hErFxz4yj+bOLkuJhWJ5SrwPy1DroCF0nsyWnMAyYU5kUbwwf8Ofs5Ym7C8KyjwdlpojkC5mzjyYY9dI=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+OjEeKQYLKqQWmGbGIW3sGOM/jd4AzAF9W+wl9uN8p2vnf4dyY
 OQTACZRp1x0UgOf95Xt2BJ4fKJtNCv+VDJ9HrjULRGB1qzpsW/KiSq3DKNE7B0gwAls=
X-Gm-Gg: AZFdTZc7xILh5dG8E8yl5xoqHcp4JfaePy+u1nYuwO2WjXZveDdYGu6BvLuEnvW4lOW
 P/cz8H83FGa7L/TCuom7phgsl9W2vls/DbkLWrHJKLZNSlpqL6hlbVwVsDK/Fzw1oil9q4L0mYB
 VVo3ww+ZvPLBYUZlKmLPLM8BYOgVY4cjyWpobxDLKHjjMReWuxsL4BDpqUPAoSIxba0ShUONp2c
 qxdWvP+z0+150qdTfJsaqFliZVV3XmNwrmI1yTkNy5PrlM3Dhzp3/3dD53faHyT2kmjD7ZoWBk0
 O9uPySrkb7T/tBniDBntEBtGt7zBSQZh9XlGpI/E90akzrOL3IaE2wGLm6g1iIEmj5xG0dqlzCT
 Pt/conAeICw2rycxd17JyLBs7bsCucSf37fpfgzLa5wlwRwRzD9c825lbCtHUZbEuS+6yhSUf+B
 kBtLdL369pRcwrNnGV9yTH+gswKlFJ7TFIRcFA/iKjnocwDvZ45AdX/OiUMBwq6ue+XlosnwhV3
 3OLIFFbhxS/XZ7F1zfpjpzpwLVjJiQYOinhWeiYaa2WtG2HoKF1RBLx0+PyKid7Rz7PRq6cnr50
 439TJUf8N3k9IHPWLc8oNidCCfDt2NY2UoEQTRcZ3xAfTyK5e6+VCoeDsPTYTihn/xwXQHxszk/
 Gk/5q1TFCjTdA6Th8X2EBmnudeNeK
X-Received: by 2002:a05:600c:c173:b0:4a1:813f:2a60 with SMTP id
 5b1f17b1804b1-4bb88800134mr834387415e9.11.1796293045126; 
 Thu, 03 Dec 2026 02:17:25 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b?
 ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb90660cb4sm1176766385e9.2.2026.12.03.02.17.24
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 02:17:24 -0800 (PST)
Message-ID: <a883abbb-4ecc-4c22-8fe2-0ba34f5bb894@linaro.org>
Date: Thu, 3 Dec 2026 11:17:23 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 0/3] drm/panel: synaptics-r63353: Sharp LS068B3SX02 fixes
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: Jessica Zhang <jesszhan0024@gmail.com>,
 Leonhard Hesse <leonhard.hesse@bshg.com>, simon.holesch@bshg.com,
 Valeriy.Yatsenko@bshg.com, linux-amarula@amarulasolutions.com,
 michael@amarulasolutions.com, David Airlie <airlied@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
References: <20261202100443.565075-1-dario.binacchi@amarulasolutions.com>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <20261202100443.565075-1-dario.binacchi@amarulasolutions.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 11:04, Dario Binacchi wrote:
> This series aligns the timings and the power off sequence of the
> Sharp LS068B3SX02 panel with the ones used on the BSH products.
> 
> Tested on i.MX8MN (BSH SMM S2 PRO).
> 
> 
> Leonhard Hesse (1):
>    drm/panel: synaptics-r63353: Set the refresh rate to 60 Hz
> 
> Michael Trimarchi (2):
>    drm/panel: synaptics-r63353: Fix the last line of the display
>    drm/panel: synaptics-r63353: Fix the power off sequence
> 
>   drivers/gpu/drm/panel/panel-synaptics-r63353.c | 11 +++++++++--
>   1 file changed, 9 insertions(+), 2 deletions(-)
> 
> ---
> base-commit: 5ce32a0c94a827ff44ee60898c28060714dcff75
> branch: r63353-timings
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

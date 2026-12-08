Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FA25606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 16:31:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DK7b4FDE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B610E10FCFD;
	Tue,  8 Dec 2026 16:31:00 +0000 (UTC)
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com
 [209.85.128.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EAC5A10FCFD
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 16:30:54 +0000 (UTC)
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bba5e17728so34049715e9.2
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 08:30:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796747453; x=1797352253; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fT47az1QJD2yzg2HVZ5JWjZHRjY90ccwJcpIWPy2ZYY=;
 b=DK7b4FDEY9WlStFywPr+r84m1s4hLGeOCyAYnN0+nMrOEubSsT2wlzAmVFm4ZgwccS
 QbKy0QxLpOtSZvV19zuQOwXoxMvVMMCdmfVxlF98oGyQNmrhEA154I8ViY5E8FG2GVHh
 4f8NHNR6BkTfgzmqU6iPemEfTjpoVAlkdIllUSamL/DjpwoIegdNKs+7WGQTOLw19ODE
 jHcP3ckFzi7GAfkknuedLAYL3OCbcxvnhqMVSJiCRDbMEATRPhuHaQ9qLwXnNJAbphFX
 2WE7bGUAes/epKwkV5XpwhWs9DXuaocjSlPNdpW9x/d1DKRJJ+8NLpH0shA+wdDpctRd
 1lKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796747453; x=1797352253;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=fT47az1QJD2yzg2HVZ5JWjZHRjY90ccwJcpIWPy2ZYY=;
 b=nV1BSHm5wHHvCwcDkdQh80BQM0J2i6qZ+fJ3MaGaV5czBjgrsug/4+d0bQc97ceV+F
 sY2zy2ig53IHGYuAli99Dguu6J5GaMdlRRLaz/2jKTcvKW1zBRWBw1SYVXXKZEgfWDvk
 +EVfyR9VJVuUT9w9KJOpzmudvThWJS5wnHaLH0sMAHVIA3zBGz7Tkgm9ljs+G4IC1Njn
 mZGv+Hyj1ACkjRFbTtCJDwe4cy0q5IfEKDeIUYcf8jK0hKC4iDxAjwLpebH0dBEuJaT0
 I7uUmgoGRKs1MTW+vpxxc/ctG1NuQ+rCF+u/ZQBP20uMz4k5iLjR8K+7oBFaogv+jLaP
 3WNQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHzC5B8wV/sU2ej/7zkKw8YnUozOwVZ/zjpzwg/V+gg5th6GDrViPu1iegH+j7GAr768cCYVUSljkk=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9Rrp9kcHl3GVVK5+HiHGaqkb5mq1NJQIw20d6dvksKCtbvsTy/
 2J9Gh3nyZZVS8nnESBer6+JWj0EoU+9tOo41YS4kJcAFckcVZKJ76sDmvdHtxC4IUVc=
X-Gm-Gg: AZFdTZctXPWCNdZtjnWQSAjqlIV+Slf2lTbNkFhuJ7Wy3onIpUD3zg7Nt/YcGMAtlvV
 h3nHvVlZYrcCL3LqUd8P59updPC6ZMF4lz5qXtLFeaMO0HRl4vn5pEQ/J2o6cHWWEJqQYl3WjnK
 ystN5VcimxOolzCzBSYmaCFxUe/Vf9TkpaQwL1RH6pbm5mLHJqUy6v0XgUg2rsxr2aRbPNK1LiT
 XyjJmSN8rP0S2P7LJYNsVnU+99lnzzp3L8z+ixIYVXyXI3A43OUGHC7CNaiUVGYZ2Z1IbTsk+dA
 pynwTa9JPVhjCSnneNAUHb9rF/9FdeHhfzzpQ7G3xjvKzTxtGK2NnD1gSARKqpIsZxMjM0NnZQW
 JSGPbkV8OOllTv9T8DJc1hW6DI1T44DyjDMIAjpErTFUDSkO+vZBlGbbEwf0ADmCWJgIIo4gyw9
 meayBGN1oyz1kw1Cbv/kZyaOC8v4YVlqHyYM+A0UOE6Rdt+refMBCG8+8z3a3pRv1LR/+nJlJxq
 a6mrQ79FaOAiL8LezTtArfkXtkTXfeZORxCwPBa+xiw35MChhs4rJTgZy9HDT8mUmdmGPtEBiJ9
 P2lPVEct2uPv7rsNpwKwLhAh+ek2EBw4qwHA89U3rvElydRsxRfuVI6BV7fc2FSgONe9Sv4U2dt
 0nGI+WNVs
X-Received: by 2002:a05:600c:4fc3:b0:4bb:52d8:73ef with SMTP id
 5b1f17b1804b1-4bbeb913aadmr309385285e9.34.1796747453121; 
 Tue, 08 Dec 2026 08:30:53 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:9658:bcbe:d2cc:2ab5?
 ([2a01:e0a:106d:1080:9658:bcbe:d2cc:2ab5])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e0298ad703sm32205f8f.47.2026.12.08.08.30.52
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 08:30:52 -0800 (PST)
Message-ID: <312fc06f-8019-4161-976f-c26d552a4a08@linaro.org>
Date: Tue, 8 Dec 2026 17:30:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH] drm/meson: constrain the DW-HDMI regmap range
To: Zinan Zhou <zinan@mieulab.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20260718090710.70534-1-zinan@mieulab.com>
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
In-Reply-To: <20260718090710.70534-1-zinan@mieulab.com>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 7/18/26 11:07, Zinan Zhou wrote:
> The DesignWare HDMI regmap declares 0x10000 as its inclusive maximum
> register. A regmap traversal can consequently read one byte past the
> directly mapped G12A 64 KiB resource. It also treats the Meson TOP window
> from offset 0x8000 as DWC registers. On the older indirect interface, the
> address is truncated to 16 bits and aliases register zero.
> 
> Limit the regmap to 0x7e12, the last register defined by the supported
> Synopsys HDMI controller. This also keeps register iteration below the
> Meson TOP register window at offset 0x8000.
> 
> Fixes: 3f68be7d8e96 ("drm/meson: Add support for HDMI encoder and DW-HDMI bridge + PHY")
> Assisted-by: Codex:gpt-5.6-sol
> Signed-off-by: Zinan Zhou <zinan@mieulab.com>
> ---
>   drivers/gpu/drm/meson/meson_dw_hdmi.c | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/meson/meson_dw_hdmi.c b/drivers/gpu/drm/meson/meson_dw_hdmi.c
> index fef1702acb14..1004108fb7ca 100644
> --- a/drivers/gpu/drm/meson/meson_dw_hdmi.c
> +++ b/drivers/gpu/drm/meson/meson_dw_hdmi.c
> @@ -100,6 +100,8 @@
>   #define HDMITX_DWC_ADDR_REG	0x10
>   #define HDMITX_DWC_DATA_REG	0x14
>   #define HDMITX_DWC_CTRL_REG	0x18
> +/* Last DWC register; direct layouts place the TOP block at offset 0x8000. */
> +#define HDMITX_DWC_MAX_REGISTER	0x7e12
>   
>   /* HHI Registers */
>   #define HHI_MEM_PD_REG0		0x100 /* 0x40 */
> @@ -564,7 +566,7 @@ static const struct regmap_config meson_dw_hdmi_regmap_config = {
>   	.val_bits = 8,
>   	.reg_read = meson_dw_hdmi_reg_read,
>   	.reg_write = meson_dw_hdmi_reg_write,
> -	.max_register = 0x10000,
> +	.max_register = HDMITX_DWC_MAX_REGISTER,
>   	.fast_io = true,
>   };
>   
> 
> base-commit: b0a652436b892eb9a036a031b33099dca036faaa

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

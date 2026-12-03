Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BF3B606A6AA
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 19:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qm73UpoL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6C673112B41;
	Thu,  3 Dec 2026 19:33:54 +0000 (UTC)
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com
 [209.85.221.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 92DF9112B48
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 19:33:47 +0000 (UTC)
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4a42b34e930so171430f8f.2
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 11:33:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796326426; x=1796931226; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Vzfu/VRIdYjbEkba4Yi2ZMjyG5Fu/bNn2e3mJ/LW4QM=;
 b=qm73UpoLc0Z4nMsWNRf+p4B62Ex+N3+uBu2f6KSvXHoEnqRCXo1aoWYTFtqKrC5ale
 P7RAl+ZxKu4B+J3q833Q4hpovUaaBhPdaQs6vxTJzDI5WuxMqoI/Bs2VA5aIi8OBduxs
 KM+pl/90xEq2SnUwn+Q0raJ0Rf8xxYop6wFU057MpLy0HCuxODC2I62Zgogz1G8HzM9T
 duXKZx8FhRkPRtOgRi6uoxbI6d5oUvd1dPfUqyhFbCfxSTWkzMfnM/xIf9Rqe+h9iJ7q
 WzKQPWhIK9I+i3j427T3D//VNvW46r/A251nO6NJO11MPXOEf0x+u0sCEovwFLcbUV8f
 zG6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796326426; x=1796931226;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Vzfu/VRIdYjbEkba4Yi2ZMjyG5Fu/bNn2e3mJ/LW4QM=;
 b=aKICIgqfkJI+y4oYWCQCjIUnf789hBuzOicwdE7xcKErYG2o5vgtC0c8T8VhZwDjiq
 bFYZDggCL+aS5NWcyk1bOOKu4+f++oRs9pi3STamI0ZLk9w87NyjeCsPKiVftg+s1F+4
 3LJc7eBXgP+CLGc2B8S1+L28MNnFEzhdYL2ynl3V26MPsxkJrHsv7zg1ZheOStb29Qgy
 PO9vCZPfnck7MH+dZ0L+u95o/XX3ysdUFzJVVotZpR7bekyJEXGDnBiT/U0zQkdxiMbM
 wDDX9kUn806ckYf7EuLPP8mqV29sg7P2qtSUZTThhpPlM0t5wYnilXA3q5fbQEMQRAuy
 R73g==
X-Gm-Message-State: APuU4Z926f6+w4jAtw9OqZwO/r89avCXwv8HxMk9drHhrKEpz2RE8Ty7
 i+q7Uelp94BbC9Qd2gszbi4LL7l4pDKoA12KcvkVXzxnJKzxQrZ43cM8u2iK6lA33wA=
X-Gm-Gg: AZFdTZf1QDD9/Lo+M0Yetxs7Ke2J3eOMcphR9odkhvdRgBzZ8E+aUywPirl9dypDaSH
 FiD176Js4jlF++tL+6NWECQxMEC4uqXFr1eVaZlDcAoFE0vSygtuUIhjyL9z9u4BfsJcKqGUvzA
 MsZnNx7oyXg7LG/THWppIjSB7/ZXTBe5pVy4TDJT5yYuqvf4+MWOD91c4FrMpIEuJta7He3mKFm
 mP9OdKRyIIONIU520pzZvE7VbPlwu3Q4A/btmqUmOjw+HSOF27uPzLB7HREf3/HjOIH1JcfNXjz
 Fi0BLW8k6cz9c4d6j5Ltj+MWm5KzJ74SRqOFMyyWi6HkeNyZLarzsmfrNxYqDb06HPCPhUxb/Zc
 dIkAxQuJ7u9Urq46ynApfOp7VLnGuuyBHGk90RQ7uoGMe4Sfk24ZjEwScTGPlkWOgoMqzQpJ527
 W69e1w6n4oLfZ8E4J5mwZ06SijlOILfrRwaMc2eBZQ7Fdu8zZJmHuk/huyhpzR7UUrPJfFHXnki
 7ehCEa6TK7feiSfAvskAV7ElNKv21qewcBtbtDFOHhu8pOIYoc1XAhLO6fvECidulx/jmch/8/5
 JYH19LL0y7ITrYKQ6ZHNG3TxBq3OpRHDOLct0gzONtAIllDsPThe7fh8w1/0q+7GzWgevDP62yR
 aHP7RqrCueQKHzNMkOEqGpgue0U8t
X-Received: by 2002:a05:6000:2b93:b0:490:9fe2:6a39 with SMTP id
 ffacd0b85a97d-4abb1baac17mr64799723f8f.20.1796326425862; 
 Thu, 03 Dec 2026 11:33:45 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b?
 ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d172f363b8sm1056637f8f.22.2026.12.03.11.33.45
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 11:33:45 -0800 (PST)
Message-ID: <cf2afeb2-63ed-4336-9183-60fd33715cf3@linaro.org>
Date: Thu, 3 Dec 2026 20:33:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 8/9] drm/meson: clear pending primary updates while
 disabled
To: Guillaume La Roque <glaroque@baylibre.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Simona Vetter <simona.vetter@ffwll.ch>
References: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
 <20261203-meson-g12a-osd2-v2-8-8a4a57d32e20@baylibre.com>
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
In-Reply-To: <20261203-meson-g12a-osd2-v2-8-8a4a57d32e20@baylibre.com>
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 20:21, Guillaume La Roque wrote:
> A flush with the primary plane disabled leaves its commit flag set.
> When the plane is enabled again, an IRQ can consume its new register
> cache before atomic_flush publishes the update.
> 
> Clear the pending flag at each vsync after handling OSD1, including
> when the plane is disabled.
> 
> Fixes: cc0c43a0450c ("drm/meson: Use crtc_state for hdisplay and fix atomic flush/enable sync for vsync commit")
> Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
> ---
>   drivers/gpu/drm/meson/meson_crtc.c | 3 +--
>   1 file changed, 1 insertion(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
> index 70acb034b812..19412d0d7432 100644
> --- a/drivers/gpu/drm/meson/meson_crtc.c
> +++ b/drivers/gpu/drm/meson/meson_crtc.c
> @@ -400,9 +400,8 @@ void meson_crtc_irq(struct meson_drm *priv)
>   			priv->afbcd.ops->enable(priv);
>   			meson_crtc->vsync_forced = true;
>   		}
> -
> -		priv->viu.osd[0].commit = false;
>   	}
> +	priv->viu.osd[0].commit = false;
>   
>   	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
>   
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

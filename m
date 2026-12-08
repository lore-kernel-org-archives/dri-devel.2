Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1D7A606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 16:28:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZB7qfNg/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4DB4C10E70F;
	Tue,  8 Dec 2026 16:28:34 +0000 (UTC)
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com
 [209.85.128.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 538A510E70F
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 16:28:28 +0000 (UTC)
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bb72b44a97so35648025e9.0
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 08:28:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796747307; x=1797352107; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YJkNem53eeBF1zKjsazoYRfJm/vrjnh+FSBgrtejm6E=;
 b=ZB7qfNg/AotcQKnpJKvZTtD/Ia7c/VkMd5ASSJHAuFSV1yHlZGW4r2BHlrpvrU/b7f
 9XBv3p/JIVSjhn/qYzwCw5DQRznUbD7lfmvUxBAYmwFT3batnkSGDy3LG0Lltt3QGFdk
 gke4jnED7xu54rs1xTCqEQ2U1RyPdzKLXDD5qimgH3cjiGyc+uojdVxQwEF0vtt0HpmD
 WBHgU3vT4WCqtc95/bZX+BE9WOL0D7f4dCpN5NApsIE2qhQ8OnmTk05R5If1qICP5d7p
 bKxmvPrmVd8yIvY7Wl3NUWi7kRO435bV60poBJmKfXbA9gdvL2CGCcBZIzcOVogASgzr
 +2Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796747307; x=1797352107;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=YJkNem53eeBF1zKjsazoYRfJm/vrjnh+FSBgrtejm6E=;
 b=UHWbUjUQHBvyEkhoEcIW4UHgqcDfxnhEFk5ZxCH+B2nTx9L1oY6c0huJfxH6PqsEYT
 WrLPND4q8jTMuzF3vDbNX9FF4fhhI6R76/gg8LwTnaJx/t7hp7l2n3Oeg2eS18yyT+/i
 HGZDJ5dZ+m8iv43wWh4hboY4txM5vS362WONS1Ks+v9Zyg4KbPq7OSLUANilDk7kYzc+
 TpasnaUr0fuixVOu/5eorg8oko8lNVFFLHGqdD8+YaI+xg7rPxidxTt5aqrT0GVzt4uG
 u/kLE8z1DmJYQoSwP12Dz+UjZbc6jeJLywYBvNYTheQ9lB4bH99S90Yp8FG34s0dRt9n
 tl4g==
X-Gm-Message-State: APuU4Z9vyhjP4RfsxkkbMFZu+3m6mONpFrL+paNAu3bdSrZMVnbW+qPR
 BHVL4RjGk3XxvxaDNPbrAr3qBcdB5C7Zdz7ELclZ5gEpmIpzXB93UYy7mRRlZD47IFU=
X-Gm-Gg: AZFdTZcMps24KIbPYx6zWJQqwLkwzHOtM5aJLNf18PSQcgoqFezYNnq69l0Pztjaue6
 qtz924CNMJp76k0j1l0cw8iy1nKmTeFFhJcJYqN7tpo6JdtMORqFGE4gxoab1ActWRFVdRm4klu
 qd9XGO0Jnho381RsR1K/N66x2ntYVZSPASD0yB/PewB4mRhiv56W0zwJZMj6E5f/seNaXYtNjtP
 nEydydOxNW7h68SguuwfH1weZY5TdJmdXsOX/w/9JAKb4NOhWB0x0tVlK8uDXSktMoZeYgQ7jw/
 +gpiLwpMsKf6wzoj8mhYWFnfCK40YEqFrXxOKDb3EkMrwkaa5sNGpVguMzCAk016X+Pno00Ke41
 uKIqPVyTv8/tFBC9jCf9sZ81+J/Qz0yItVY9p3uGv5hlBQlbJ3KhJETjpe+3sp3aZ2/eQ4wjQ5a
 z+myU4bpC0Ml6yaW1a04izfn+SAoaM6OqG4j3vcc5aFgR1vtNCvfnAW4PKBZ7YY75jAhe5RpCaY
 WBSjV0xf3jhUPYan2gS4pFZmCgCM2GuB4Fj0tanPD+B41sBK4kiZD4eLYz+hElT6/YZ23qgqwPb
 XjTZWhXzIw246JHEK8UqOHVZhPZ78ynx8FNurlgsKHJi7/O+cn052S8htEaMmsEPLDzs5k+eABr
 wq3FUOF8=
X-Received: by 2002:a05:600c:8b67:b0:4bb:c483:ecaf with SMTP id
 5b1f17b1804b1-4bbeb6fbf6fmr295715125e9.4.1796747306415; 
 Tue, 08 Dec 2026 08:28:26 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:9658:bcbe:d2cc:2ab5?
 ([2a01:e0a:106d:1080:9658:bcbe:d2cc:2ab5])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc07bf4d26sm32906835e9.1.2026.12.08.08.28.24
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 08:28:25 -0800 (PST)
Message-ID: <d9d3ca4b-76a2-4581-b34b-fbcdd2bb2c20@linaro.org>
Date: Tue, 8 Dec 2026 17:27:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v5 00/11] drm/meson: add a second RGB plane on G12A
To: Guillaume La Roque <glaroque@baylibre.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Maxime Jourdan <mjourdan@baylibre.com>,
 Chris Wilson <chris@chris-wilson.co.uk>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 =?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Simona Vetter
 <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org
References: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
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
In-Reply-To: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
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

On 12/7/26 17:10, Guillaume La Roque wrote:
> VD1 only accepts YUV buffers. Add OSD2 as a second RGB plane on G12A,
> G12B and SM1.
> 
> OSD2 supports linear 32-bit RGB buffers, alpha blending and clipping.
> Scaling, AFBC and interlaced output are not supported.
> 
> Tested on VIM3 with modetest and atomic KMS tests: 1080p, 720p, clipping,
> framebuffer offsets, alpha and enable/disable cycles. Canvas pitch limits
> and devices-only suspend/resume also pass. On v2, a green 100x100 OSD2
> plane at (1000,600) was checked against a border drawn by the primary
> plane.
> 
> Runtime testing is limited to VIM3 (G12B); G12A and SM1 are untested.
> 
> Based on drm-misc-next at b5a1ab58fb65.
> Built for arm64 with Clang and W=1.
> 
> ---
> Changes in v5:
> - Sashiko found an early canvas release on unbind (patch 9) and a clipping
>    overflow at INT_MIN (patch 10) during local runs.
> - Check OSD1 address alignment even when the plane is fully clipped.
> - Check the AFBC offset and size at framebuffer creation. Use the
>    superblock-aligned height for the G12A decoder.
> - Send the flip event after the OSD and VD1 updates. Keep the old
>    framebuffer until that flip completes.
> - Stop ENCI on CVBS disable.
> - Set up the OSD2 canvas before enabling the plane.
> - Link to v4: https://patch.msgid.link/20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com
> 
> Changes in v4:
> - Reject unaligned OSD1 framebuffer offsets.
> - Publish page-flip events with the pending updates and clear pending
>    OSD1 updates when the plane is disabled.
> - Link to v3: https://patch.msgid.link/20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com
> 
> Changes in v3:
> - Rebase onto drm-misc-next.
> - Link to v2: https://patch.msgid.link/20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com
> 
> Changes in v2:
> - Address Neil's comments and add his Reviewed-by tags.
> - Keep the AFBC preparation in the OSD2 patch.
> - Lock the legacy CRTC disable path against the IRQ.
> - Split out the OSD1 pending-update fix, which also applies to older SoCs.
> - Bypass the OSD2 RGB-to-YUV matrix on DSI.
> - Flush OSD2 only when its plane is part of the atomic commit.
> - Document the DIN0/DIN3 bypass paths and check an offset overlay on VIM3.
> - Link to v1: https://patch.msgid.link/20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com
> 
> ---
> Guillaume La Roque (11):
>        drm/meson: honor framebuffer offsets for the primary plane
>        drm/meson: isolate primary plane scaler setup
>        drm/meson: keep RGB scanout state per OSD
>        drm/meson: parameterize the G12A OSD color matrix setup
>        drm/meson: handle primary plane zpos allocation failure
>        drm/meson: select RGB plane registers by OSD index
>        drm/meson: serialize OSD state updates with the IRQ
>        drm/meson: publish pending plane updates with the flip event
>        drm/meson: release canvas slots after stopping scanout
>        drm/rect: avoid overflow when clipping distant rectangles
>        drm/meson: add a linear RGB overlay on G12A OSD2
> 
>   drivers/gpu/drm/drm_gem_framebuffer_helper.c | 116 ++++----
>   drivers/gpu/drm/drm_rect.c                   |  19 +-
>   drivers/gpu/drm/meson/meson_crtc.c           | 200 +++++++++----
>   drivers/gpu/drm/meson/meson_drv.c            | 134 ++++++++-
>   drivers/gpu/drm/meson/meson_drv.h            |  46 ++-
>   drivers/gpu/drm/meson/meson_encoder_cvbs.c   |   3 +
>   drivers/gpu/drm/meson/meson_encoder_dsi.c    |   2 +
>   drivers/gpu/drm/meson/meson_osd_afbcd.c      |  36 +--
>   drivers/gpu/drm/meson/meson_overlay.c        |   5 +-
>   drivers/gpu/drm/meson/meson_plane.c          | 418 +++++++++++++++++----------
>   drivers/gpu/drm/meson/meson_plane.h          |   2 +-
>   drivers/gpu/drm/meson/meson_registers.h      |   5 +
>   drivers/gpu/drm/meson/meson_viu.c            |  57 ++--
>   drivers/gpu/drm/meson/meson_vpp.c            |   3 +-
>   drivers/gpu/drm/tests/drm_rect_test.c        |  29 ++
>   include/drm/drm_gem_framebuffer_helper.h     |   3 +
>   16 files changed, 743 insertions(+), 335 deletions(-)
> ---
> base-commit: 215a33db83473a5e9826301b7648084d1568092d
> base-tree: https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
> change-id: 20261124-meson-g12a-osd2-24b18a3c10c8
> 
> Best regards,
> --
> Guillaume La Roque <glaroque@baylibre.com>

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

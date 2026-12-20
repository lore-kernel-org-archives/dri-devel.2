Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7AB3606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 04:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=Inty5OBN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 55FEC10E0CF;
	Sun, 20 Dec 2026 04:31:15 +0000 (UTC)
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com
 [209.85.218.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E52CD10E0CF
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 04:31:08 +0000 (UTC)
Received: by mail-ej1-f53.google.com with SMTP id
 a640c23a62f3a-c598e30a5a8so202738966b.2
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 20:31:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797741067; cv=none;
 d=google.com; s=arc-20260327;
 b=q1fpKSjPjBtHikKiMklApY/zsXIbVf1fdTQusbHOn4VnorZtik9kpnr3y3sn3ov5a7
 S6magcInSW22G98JsfjoFnxIobUfkAbApJ71kIPMofmz7S7Wwb5yc0T3TQs6TpSR8cfa
 ny/Jy54d02Ct8idZXDWIMvQ5rOzpRG/CN3zEw+AWTIkVAsUg9kR3R2Wp2gYqFvK0PCs5
 s4b3iCT/ntMlErf7XkdhWLcPa82rW5o6NPd5MJudDfdg+s7kTwZx0nbhTp1Eg9nxl6pR
 adTI5Xf9mEUjs2hHy7edNkrYdp2ChwwxuC68mOQduGBf4/XETDnS7kSpyl/Jg1C6i680
 Z0Uw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=0cm/LxjMtNomm9kkNy+P7Qr6I8rH/yVMCXiw3e6guFs=;
 fh=52MjTxkhmMPRH07PmIiNkqtpRRklrjxwWkdlYugBdaY=;
 b=oKbh7MAx+jcBxHXr3swQF2nzNiR0ovUZMNPXx42qGR1DPuhOm6bt+qK3TrOy2fIDnh
 FGhvXkRyGdAejAzoKVFL6ljTC6oLYj+7Y9xwB5m8wyZ22ACP2v9EkamRalPtKbkwNSgw
 1Bf7va6eGUJrqFtMQhY+RLQ9QopYdbx6+RLf0GLWQou27DvHFXhfNkC5eg14zhaapGII
 +tgfJo3cspMt+D+WZ4TVhtQY45WoGkfvZBSAV7qEyvFlusDr/1uxKYDdbj0ri6kRsg+Z
 AZo4+m7W+qr9o9G4Ol/FlNMVpVj4u9tt9iasjA+NjDfuM55kL1dPQi784E+TgKevehTs
 yUCQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=flipper.net; s=google; t=1797741067; x=1798345867; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=0cm/LxjMtNomm9kkNy+P7Qr6I8rH/yVMCXiw3e6guFs=;
 b=Inty5OBNTDBWFGnY6Yg/Q1HgBDrhmP83N954va/Vpy+bG57ZSt7ljmnekn+nQOG/VA
 WV/QjEuiPTGSaMsCI4hQ63GagsgCaKagQe664l6rhR0Q5uYPvPzw0hljxZdhW1aSNUTE
 RlhO3wCT9PRjN/QIbQ3q4ChJbm8ckIwH1FT/rnxo03Y38cZqebDpl6wUpmAn/aB/7KuY
 5SbnthL440g/u9+2QswSvDNEFYwedlQU/4B8JUWMM0Y3gsv2qObj2AxzFGnYDMPpbdQ5
 HMExp5qvGkjcD3J/rKDNtfI7fLO4idC3+a3SO2NTZbzPNxGQz9c9CsDaUWbOwc9NUM8A
 P8bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797741067; x=1798345867;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0cm/LxjMtNomm9kkNy+P7Qr6I8rH/yVMCXiw3e6guFs=;
 b=X+IjvsshocnqwURXmoFfxlOnvHNbFkR3XbxBBUmLTsQPUmnDMFsE4DWEkYXFtGRdW7
 V+k8f0pChZG571WxMWis4SOpf6siorSrPmk9b3GV102052pTfF4ma82W+KE6hEVPn1rp
 I141tHG09htNKnv697KmHbft/WEgmrg19UzKqWrg4YK3cTEJo7JoOD7CMr/2+tkWjV61
 WJ3gVcPJO8wh9FvV6tlYpPhwhbj0G1tsX0F/n6q/Kgr6HSaI9rqJhT5u+Yjy3BCRsMIn
 8GjQ+cwq7lqcgtGjAR5xvRZV6Xj+eIwLDdYEI98Ed24QXz6uVkyum5Go2XtVzE/A9LO7
 kk5g==
X-Forwarded-Encrypted: i=1;
 AL+hErHl8uSGgwUJEfRnr5oJ/68wdL0GQefG/9XHMe3cf34ZldLrASZKcfNSBK9kljvdjH+SNQdfeAXObtQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGVqU7gufpuyMt6iYEBpj/AW2CK4gKnlJiirZkoO2VaEenRktNh
 PCp5pwFVRjyWGdwEVw42LoGAmTBSvq5uLvxa3sKX/M/divZGpmMZIfwAV0xh16Aw8OwDPT/8xsG
 rcjjoszT6JtZbDoSjJ/ewOBTeBTXyiumiFenA1dYBGQ==
X-Gm-Gg: AZFdTZePks5HmI0K3v2VBIODs07F1VbAaravTypJvvAEEYOUjwRWzWKay0Ma1v4z/0a
 F53jJBHxnudK3fo8JZ6jKVYWPuqHh1svHjpV0EG0Ci9YHAzPyiljKoFRU2WqslCGpPwp6ZuCKCG
 ykwVW1SfFJcFUy6H8kXu32N2N5XezWSdAapwCZdvj5zPe/Bx9mQ9VThx7qtEqSz+H3f4Q9aN1rh
 VkZExD3MwybhCeK8nmsKEm/q4fqEVwc7gGuxCa03UHfv81jocBtuF9ivzE5hBsqwgY7ITpsgLBA
 Tq5UdcBtpbfSXgYK2K8GzAQWyKm9ei0Iehctt0fYnrVNgMdo9AmjByQPF+BuVB5IL5QgdjQMBPp
 OJmp4xvGzziyOV0KQ7GEE0oJVhBSVIWsiL5II2uLaqXOBLolAgA9bmI89h2t6X/TLy3fUXYh3Ce
 ylKjXhQGpX7FoG
X-Received: by 2002:a17:907:3e1c:b0:c49:8fa2:4a22 with SMTP id
 a640c23a62f3a-c599c70c8f0mr153216366b.41.1797741067264; Sat, 19 Dec 2026
 20:31:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219-vop2-check-dclk-v2-0-9b60655e3cd6@rock-chips.com>
 <20261219-vop2-check-dclk-v2-2-9b60655e3cd6@rock-chips.com>
In-Reply-To: <20261219-vop2-check-dclk-v2-2-9b60655e3cd6@rock-chips.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Sun, 20 Dec 2026 08:30:55 +0400
X-Gm-Features: Aa3M54o0SbpgqYCxJc5VRQQj9HyG5OIZFLRwc0bvrNk-mJaZ8UjsYhyEUZWKmXg
Message-ID: <CAKTNdwGRN0V3WFTi1AMtM7KOn8sH2_KetcHHKHq3CyKc0AdxPA@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] drm/rockchip: vop2: Extract HDMI PHY PLL parent
 selection helper
To: Chaoyi Chen <kernel@airkyi.com>
Cc: Sandy Huang <hjc@rock-chips.com>,
 =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Damon Ding <damon.ding@rock-chips.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chaoyi,

On Sat, Dec 19, 2026 at 11:33=E2=80=AFAM Chaoyi Chen <kernel@airkyi.com> wr=
ote:
>
> From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
>
> Move the HDMI PHY PLL parent selection out of vop2_crtc_atomic_enable()
> into a helper for reuse.
>
> Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
> ---
>  drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 44 ++++++++++++++++++----=
------
>  1 file changed, 28 insertions(+), 16 deletions(-)
>
> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/d=
rm/rockchip/rockchip_drm_vop2.c
> index 76d151b8bc52..c7e68981707d 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> @@ -1816,6 +1816,33 @@ static bool vop2_hdmi_phy_pll_usable(struct drm_at=
omic_commit *state,
>         return rate && rate <=3D HDMI_2_0_TMDS_CHAR_RATE_MAX_HZ;
>  }
>
> +static inline struct clk *vop2_hdmi_phy_get_parent(struct vop2 *vop2,
> +                                                  struct drm_crtc *crtc,
> +                                                  struct drm_atomic_comm=
it *state,
> +                                                  struct drm_crtc_state =
*crtc_state)
> +{
> +       struct clk *pll_hdmiphy =3D NULL;
> +       struct drm_encoder *encoder;
> +
> +       drm_for_each_encoder_mask(encoder, crtc->dev, crtc_state->encoder=
_mask) {
> +               struct rockchip_encoder *rkencoder =3D to_rockchip_encode=
r(encoder);
> +
> +               if (rkencoder->crtc_endpoint_id =3D=3D ROCKCHIP_VOP2_EP_H=
DMI0)
> +                       pll_hdmiphy =3D vop2->pll_hdmiphy0;
> +               else if (rkencoder->crtc_endpoint_id =3D=3D ROCKCHIP_VOP2=
_EP_HDMI1)
> +                       pll_hdmiphy =3D vop2->pll_hdmiphy1;
> +               else
> +                       continue;

I'm wondering if this clock source is also applicable to eDP?

Best regards,
Alexey

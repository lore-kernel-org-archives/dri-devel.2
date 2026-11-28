Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 933DF606A31C
	for <dri-devel@archiver.kernel.org>; Sat, 28 Nov 2026 12:32:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bK26jynr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8E03E10E06B;
	Sat, 28 Nov 2026 12:32:28 +0000 (UTC)
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com
 [209.85.160.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 217BC10E06B
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 12:32:23 +0000 (UTC)
Received: by mail-qt1-f179.google.com with SMTP id
 d75a77b69052e-55d2d380f6aso96197261cf.2
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 04:32:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795869142; cv=none;
 d=google.com; s=arc-20260327;
 b=XKvJwv+okH/69VkPOy7I4swbDP3W16e1l3zjhBUQ/PN8kregkuRxxURYk+kEB5bxuS
 sGQM3CxfdvU5+6SdZlfRC5ovc65hS5xL8H5CPH3hszBa51BHoD6yAE7H9mBb/5vIx2LG
 Z/DQoMhXYjsq8A5fFoNWftjh4ksyYBPdx0pYgQKDF7atVsFaBhN/oYqwRTMmO7pNwD4u
 vshOzAmiwLp5y4g+snMgaRGm/340iEZSQEZofdz1R+qm83M+KJtYasbHMOQGjlQzt/GO
 foNm0zBjw6NXExa/AJ5X9iJWj51GY6QoifuFvV9hTKnMKo+4R/tqqaRs8TCQZ1sD1K5M
 T5sQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=HgH3G1IMY5/oQi3SfRPGzW25VEa+KdwR3lTkeuHkhmE=;
 fh=0t3ctho2ff64Uh/5Kd1yJrdwaX9Gr/G36pesZ+yjIwc=;
 b=ND5TSGzuY+5LcM7q09qF215GtWE4eIcCRPZ10qAeKyRdQhfNVn51iLjwzH7lcGtPWj
 12ndA4/2dyj5MBF60/Z4QbyuFzgptUfeHV4CwhJdbKbTjQlKXnYJI5s5BGbezdgHlNFd
 sJF2yCeAdGT5Mh30qnY6Ba2lEYhUya3zL2gKs1lnijN901l2N2CtAXan4tWrc1SIkfba
 3BcKK799m+a3URp63AXulnoY6ZS5GFUTGrEbXAVEpDqiDGhxZ2pfXk73hvjvlLrbWH+k
 bSMKZ5w8nQUPBGntWgAfXd8SkMZcCsrd30/cX6J7AjPnF+8E6wflzHjzBNqZxCd3hIFk
 nnvA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795869142;
 x=1796473942; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=HgH3G1IMY5/oQi3SfRPGzW25VEa+KdwR3lTkeuHkhmE=;
 b=bK26jynrUXY6ynJ9sXBEA72Ed4+LZaP3oBubrYe7K4tH8Qr8fvtoU+9xYuaNfH3gln
 xrUySgcRrMYYwnmyZPFsCTo3+CPI0+LpRuP4h7YICxqRA84FU9O79D/KJZoVhYSbdHKA
 J2pytfd+r3YAScnjhWdRbck8gkMOqnYxs4veQtlQvZ9hvXb1eLetzpjpxynv52g56+bG
 uT9evl4KF8NRy6UkzlmygBAYkH7sPhRMVNXctpsdiyKz/560CGxt/vC8Wxrm7m2t8DA4
 71Mx7/C7btZ8E1l9y7+rmGUsXSt/Y2W94zY9OPTivojNhD7Q0fpiVwzdHEU88NwFzkim
 IBng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795869142; x=1796473942;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HgH3G1IMY5/oQi3SfRPGzW25VEa+KdwR3lTkeuHkhmE=;
 b=a0xchYzvFvw+3zja06Tyz5W/uz1YXTiYW32MRCuzDVgLf8FznbjUBUEiOtQEjNOzIA
 suJb3BqD/aseyxlAr3YXbFzPSwbulLPLw1x77Qay8VdQdb8FDBJBf6+5L+vt3EjD79UK
 mEY2rXnbNsBQ5ICNcDAIjx/Z/QuxLmV5v/6aX9sxMv7W10V69qZm8K83ZWiZvi9TGdXv
 1Cwd/pq/XeR6qeB6Qt0muDpCV0wWatGOJh4PTcZbJUrU9BnqDqt80Q5T/uytIP/lgjO/
 /QsIbEW3OuVX3bEY4RSWj1AOI0nlGyt6/YKucA3pMf9kGJNuayfkqHoJkxNQQPqwEWCz
 3VYw==
X-Forwarded-Encrypted: i=1;
 AL+hErE/pXNtt38bTPzc5oNsZw7tgY/tCavJQTDKDCUclGadh5hFiLw1VB2a61n4ru6MIgiX56BiJquRqHM=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8837qPJ9MKoF5tB2l0qg6nn7YgrKaY5cCjbc9848VZQ20e4csX
 8v7THQauXxnjZ5K6UyuLw+Tqc/4luRRQR6JBDTMjYn6w3Dh77TdJ7FMOZcJnOvdLIBxlh+vGGVM
 wB1PPRY1ZHMgRW2zgAnZTExha3WRfiOuH9E/1qh2vQw==
X-Gm-Gg: AZFdTZcynrZFM5WYWj4m2GS5toufdpkmhsw6hDa93bxirlSjNP2SDTWpKQAj623ftap
 j7w+73Wb1p7ABzi16ttb3GCzv4+HxAh0VH1KD98dUTINMDF001ShD9PYefmSJt3VrhaLIv3Wt5B
 UU1s2Mph1fUf7hvPJn3Lz1IQIfcu/A7Hw/q+tEmK5lK5DsRdF7J08Bwp922DdqU+tSUy4DN38d/
 0XlyUXdl+4Z3wtnsmouXzFkVhQAHf5lk2P+TokZlmGqAzkUL6Zz3r2+gIrQg3iibj8q4z6pGAk5
 S2B2HzUPBjx6cypHU+PlZsbxrdY2ctPlKMHsayWLWyagy9PmI/5G/oH3j+udS6+szw/1/NxDHaa
 fCDxezzOxXnj2Os85aCNB/vyRCoTEnwToXaiwwuNmD0SUH/UhsxEZ7y97/D1jYMY0jhsvY0d+tO
 UcSP5nCcFZJRGMqBLvU50nK0fl4sROF5kSbceI1L7z3i4=
X-Received: by 2002:a05:620a:6491:b0:93e:5dcb:eb9b with SMTP id
 af79cd13be357-949ba9b3b89mr4296589085a.42.1795869142029; Sat, 28 Nov 2026
 04:32:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120-ethosu-fixes-v5-0-52d459acdb84@kernel.org>
 <20261120-ethosu-fixes-v5-15-52d459acdb84@kernel.org>
In-Reply-To: <20261120-ethosu-fixes-v5-15-52d459acdb84@kernel.org>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sat, 28 Nov 2026 13:32:10 +0100
X-Gm-Features: Aa3M54oz6YEBVz4CgXKG8v0WOF26xVlZhTDNrqvmm_YzBRVyfpbh5y5XpFnLiRg
Message-ID: <CAPsqS2TKu+m+0tzJmA-z_3oLsVMJeGZzy_=-fNLzW3YJrGe_xg@mail.gmail.com>
Subject: Re: [PATCH v5 15/19] accel: ethosu: Validate resize operations
To: "Rob Herring (Arm)" <robh@kernel.org>
Cc: Oded Gabbay <ogabbay@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Rob,

On Fri, Nov 20, 2026 at 3:58=E2=80=AFPM Rob Herring (Arm) <robh@kernel.org>=
 wrote:
>
> Resize input coordinates are controlled by the scale, offset, and step
> registers. Require those values to be explicitly programmed and validate
> their scale and step relationships before calculating feature-map bounds.
>
> KERNEL_WIDTH_M1 and KERNEL_HEIGHT_M1 specify the input dimensions for
> resize, not a convolution footprint to add to each sampling coordinate.
> Compute the final sampling position using the signed resize offset,
> check it against the input dimensions, and include the upper sample
> only for interpolation modes that use it.
>
> Pass zero-based maximum coordinates to feature-map validation, as for
> other operations. Keep the block-step relationship based on the stored
> M1 block dimensions, as required by the hardware.
>
> Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
> ---
> v5:
>  - Use signed resize offsets and the programmed input dimensions.
>  - Account for interpolation mode when including an upper sample.
>  - Avoid adding input dimensions to the sampling footprint or converting
>    the maximum coordinate to an element count.
>  - Do not validate an accumulator input for resize as the accumulator is
>    never used for resize.
>
> v3:
>  - Fix width and height calculations to account for kernel size reported
>    by sashiko
>
> v2:
>  - new patch
> ---
>  drivers/accel/ethosu/ethosu_device.h |   8 ++
>  drivers/accel/ethosu/ethosu_gem.c    | 161 +++++++++++++++++++++++++++++=
+++++-
>  2 files changed, 168 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/accel/ethosu/ethosu_device.h b/drivers/accel/ethosu/=
ethosu_device.h
> index 368daac25acc..6aa7f035f32c 100644
> --- a/drivers/accel/ethosu/ethosu_device.h
> +++ b/drivers/accel/ethosu/ethosu_device.h
...
> +
> +static int calc_sizes_resize(struct drm_device *ddev,
> +                            struct ethosu_validated_cmdstream_info *info=
,
> +                            struct cmd_state *st, u16 mode)
> +{
> +       struct ethosu_device *edev =3D to_ethosu_device(ddev);
> +       u32 ifm_width, ifm_height;
> +       u64 len;
> +       int ret;
> +
> +       if (!cmd_state_reg_is_set(st, NPU_SET_KERNEL_WIDTH_M1) ||
> +           !cmd_state_reg_is_set(st, NPU_SET_KERNEL_HEIGHT_M1) ||
> +           !cmd_state_reg_is_set(st, NPU_SET_OFM_BLK_WIDTH_M1) ||
> +           !cmd_state_reg_is_set(st, NPU_SET_OFM_BLK_HEIGHT_M1) ||
> +           !cmd_state_reg_is_set(st, NPU_SET_RESIZE_X_SCALE_N_M1) ||
> +           !cmd_state_reg_is_set(st, NPU_SET_RESIZE_Y_SCALE_N_M1) ||
> +           !cmd_state_reg_is_set(st, NPU_SET_RESIZE_X_OFFSET) ||
> +           !cmd_state_reg_is_set(st, NPU_SET_RESIZE_Y_OFFSET) ||
> +           !cmd_state_reg_is_set(st, NPU_SET_RESIZE_X) ||
> +           !cmd_state_reg_is_set(st, NPU_SET_RESIZE_Y))
> +               return -EINVAL;
> +
> +       ret =3D resize_axis_size(st, 0, st->ofm.width, st->ofm_blk_width,
> +                              st->ifm.width, mode, &ifm_width);
> +       if (ret)
> +               return ret;
> +       ret =3D resize_axis_size(st, 1, st->ofm.height[2], st->ofm_blk_he=
ight,
> +                              st->ifm.height[2], mode, &ifm_height);
> +       if (ret)
> +               return ret;
> +
> +       ret =3D feat_matrix_size(edev, info, st, &st->ifm, FEAT_MATRIX_IF=
M,
> +                              ifm_width, ifm_height, st->ifm.depth, fals=
e, &len);

If I'm not mistaken, st->ifm.depth contains IFM_DEPTH_M1, but the
pseudocode in the U85 TRM at 3.10.11 shows the hardware using the
depth in OFM_DEPTH_M1 instead. Can you please check?

The same problem seems to happen for depthwise (3.10.3) and for
pooling other than
reduce_sum (3.10.10).

Regards,

Tomeu

Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC72D606A31C
	for <dri-devel@archiver.kernel.org>; Sat, 28 Nov 2026 12:39:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=c7txoyHE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 44DEE10E5C1;
	Sat, 28 Nov 2026 12:39:40 +0000 (UTC)
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com
 [209.85.160.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0040C10E69D
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 12:39:33 +0000 (UTC)
Received: by mail-qt1-f181.google.com with SMTP id
 d75a77b69052e-55d30c054dfso89154951cf.0
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 04:39:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795869573; cv=none;
 d=google.com; s=arc-20260327;
 b=CxWjWgOEEqC1sNV0pP02FPwjFboJuJHQZF9fp/h1JlbeQYzD3ARxaloDCjM5QAwMEy
 5oLvHh8oUTficUxITk4RlasdKgAsipRUaJJU15jsI9bh0hZx+sEfhqVnxqUdLZpGg/KK
 cxniNEMtqrnactFe1eVRyw4hu70h9NMUIlL63H2ZlecQZ/tuG7n275md2wxl3YLkuujX
 H+G6YdExK7mLXIIHiHD4WZWapQfFj4IXaGp0Ga61cLVgAaz1vMl2G7dsXAY1RX+RZgKJ
 SZDFjSIQnucy139eQr5IXQxdOA5oM7HsIFJWu6ODBW2707DnkHjyiFQySKucAGElZzIz
 8X+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=LP5lwouaH4Bu3n5GkilT+zZHlYTgic3W8tCjtt3bVRk=;
 fh=wHWE2AJgQk2YNIYaA0NjdiLcxlSwVL9uANlI86bG9Dc=;
 b=OeSzjB0inwx6BE+5E/49xaDCeG+lweEgU/Xp3VV5vBX2anTfbgwFbOjALBRT3mwuiW
 w+ZvWRq2hrnpPhVr4MQLCzPOmhfql6w0MOifY+dYCVmUQbTHoR16uio3lsIUnEAQgwGK
 1QcPUz5PtPrwqDfMTASp+JnEwEYA0d/+BQdsfq0VuiYnS1+rg90t5oR3/O/kfzn04pQT
 kPxDeprjx8wy+feu+TsO3/Rnb9sIpQq6tUbohVvcL2JXppV2L777yZU1rtESb7WBOlOz
 +AFNTv6RgjGONqlvAlk4WFE6zaOKL3Vnkj2iBmvK1lk6sI8hrqQC2MTe4A4H4gGjE5O+
 5+3g==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795869573;
 x=1796474373; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=LP5lwouaH4Bu3n5GkilT+zZHlYTgic3W8tCjtt3bVRk=;
 b=c7txoyHEJaMn+vPgvIaJMbIXBjQWIlQsvZ2egvwplahtLXijxFuP7E7GHsGyomswFH
 jDX+xiJ6sJFKeNIeJA5zOB3D4Y3ROx7cX3v+nHX6zkBZprrTxeQEGSemW6Jpz3RUGhaF
 yE2YhYgmFQaeb9p5YbPxHeRyMqtP+crCgPotGuewT8aSnVXCBtn1CInt1qhzJpVrotj7
 PnBwAKfSaHwMnhGBuebHgQwoIMfEqOTqwBkUSWCqNxCssSi0ZzkfZlXtnrbMUggyy7He
 kIalKMEsxEdTf/Gcu6Wtp/M3sK0xl6h6jalQo6b20AxOgf3jz09buCulTwdmJd/bFRDG
 vzFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795869573; x=1796474373;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LP5lwouaH4Bu3n5GkilT+zZHlYTgic3W8tCjtt3bVRk=;
 b=q5KnhnpNfYBrBLyfwsFZq2Zbf6/0m/txxb0ZWeVIjAy/U90DQhN7UBWBs0ZD6wFTjJ
 b3odC3YyZ0I34HHG+IGEgMNTMQ4tsMfJ1w7GkP2dFiPTlwwlORtkHKXsuUs8nE6DJMRw
 xNRYOmFqBQtGjVDUE+o6aoOB2t0auc1NwiJ1w55Xk57Et6uDKyY6NW4TluBVDRaUdeEW
 LW8PNUx+Qck95OIm+j7ims6HwayedXNemKcSNMkWhnsZT45pFzthuQzFlimXfUExDx5r
 DQFakpv/cGsuUP8WbsCoA6UqWv8SgNg6PFpNGhKuOiQNaRt7cup7m5A7VCFbkHaarcj8
 aS+w==
X-Forwarded-Encrypted: i=1;
 AL+hErEd3Gtrm5hiqFN8zG2wufNovZ1WlbXqPh9tGhLDcaSWRQs4EyetzW5arEcmx7YYEGfGqkzKU8Tlkm8=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9tZT8ofPKn0yrLjUYARWVpre8KRGpqzp8EzerGwZblR0GHnHYj
 NBU34L9+gXrWGyY2x0OFhG/dQDNTjtDZheRjQOmYQFe1oms4V/LRoW5n3LHFTZ9BEEZ8cxpRnpe
 FXzFUeeqEezMkT83kKX6d35vDiJ3qEjeu3f0uYqPyWA==
X-Gm-Gg: AZFdTZcbZ25JsudUTHruKRnW47i8Kz4WR3vQWQ3nPmZBtXUvCDWMNJWYnZN6HlJz5rs
 Sea1IWRNxPOffRp096+6qTpluxft9es5NBOv5WpbSinxQIL/Hc4Zzg6n59Z3Dnso12so1m3ptUP
 DOk7cmoS/yh6jINE13OJomjThvOXeWphx+NEzuL6X0xcjQgYRamTj0joK/93nqDw9sXSAZOtLQz
 ffCrkY7xK5ursNs5hmguVZ9b8Moi5GVioykgBp/ragpdbWignhblL3q4l6b0iNNmgnrpUqWr827
 M8sU4JCEJnDDBCKE0tiwFPY/uSMP+FUZiYE3yK8DBUTmFj9Mpq4+JGqrvpC4KKYZdiEvmSgonHP
 nlbGznKn2TmDbS01QotjQDtyXzUee2wMC7ouTA5vLn8to18kcc1yq2XuRt/NCJK6+8v9sZ0bCNJ
 HYrWaZiNzpxOdLlaiSo2k=
X-Received: by 2002:a05:620a:4004:b0:93c:9c0b:3898 with SMTP id
 af79cd13be357-949baa1565fmr4667037185a.59.1795869572920; Sat, 28 Nov 2026
 04:39:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120-ethosu-fixes-v5-0-52d459acdb84@kernel.org>
 <20261120-ethosu-fixes-v5-18-52d459acdb84@kernel.org>
In-Reply-To: <20261120-ethosu-fixes-v5-18-52d459acdb84@kernel.org>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sat, 28 Nov 2026 13:39:20 +0100
X-Gm-Features: Aa3M54rdDX9otZl0YmDbbG5JXwSVr_ufI9n-5pDORB0v7vvtL9kARUZf-Qg0jf0
Message-ID: <CAPsqS2TLe3eO23BewwJzkUr25X220oC-qTfBH4FeEzET=P2WWw@mail.gmail.com>
Subject: Re: [PATCH v5 18/19] accel: ethosu: Support IFM upscaling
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
> Track the IFM upscaling mode while validating command streams and
> adjust feature-map bounds for its 2x resampling modes.
>
> Resize operations require no IFM upscaling, so reject a non-default
> mode there. Ethos-U only defines upscaled IFM reads with unit kernel
> strides and non-chained storage. Reject incompatible state when the
> operation actually reads IFM, including elementwise operations, rather
> than checking when registers are programmed.
>
> Also enforce the pooling-mode restrictions: max/min cannot insert zeros,
> and reduce_sum and argmax do not support IFM upscaling. The coordinate
> reduction used for bounds checking must not be applied to these
> undefined hardware configurations.
>
> Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
> ---
> v5:
>  - Reject various invalid modes
>  - IFM upscaling is not U85 specific, but supported on U65 too
>
> v4:
>  - New patch
> ---
>  drivers/accel/ethosu/ethosu_device.h |  7 ++++++
>  drivers/accel/ethosu/ethosu_gem.c    | 46 ++++++++++++++++++++++++++++++=
++++++
>  2 files changed, 53 insertions(+)
>
> diff --git a/drivers/accel/ethosu/ethosu_device.h b/drivers/accel/ethosu/=
ethosu_device.h
> index f8066a9cf610..40b7f28ae61d 100644
> --- a/drivers/accel/ethosu/ethosu_device.h
> +++ b/drivers/accel/ethosu/ethosu_device.h
> @@ -93,6 +93,12 @@ struct gen_pool;
>
>  #define NPU_CMD_CTRL_CMD1              BIT(14)
>
> +enum ethosu_ifm_upscale_mode {
> +       NPU_IFM_UPSCALE_NONE,
> +       NPU_IFM_UPSCALE_NEAREST,
> +       NPU_IFM_UPSCALE_ZEROS,
> +};
> +
>  enum ethosu_cmds {
>         NPU_OP_STOP =3D 0x0,
>         NPU_OP_CONV =3D 0x2,
> @@ -109,6 +115,7 @@ enum ethosu_cmds {
>         NPU_SET_IFM_PAD_BOTTOM =3D 0x103,
>         NPU_SET_IFM_DEPTH_M1 =3D 0x104,
>         NPU_SET_IFM_PRECISION =3D 0x105,
> +       NPU_SET_IFM_UPSCALE =3D 0x107,
>         NPU_SET_IFM_BROADCAST =3D 0x108,
>         NPU_SET_IFM_WIDTH0_M1 =3D 0x10a,
>         NPU_SET_IFM_HEIGHT0_M1 =3D 0x10b,
> diff --git a/drivers/accel/ethosu/ethosu_gem.c b/drivers/accel/ethosu/eth=
osu_gem.c
> index d2884d9922ae..b4544298742f 100644
> --- a/drivers/accel/ethosu/ethosu_gem.c
> +++ b/drivers/accel/ethosu/ethosu_gem.c
> @@ -167,6 +167,7 @@ struct cmd_state {
>         u8 acc_input_precision;
>         bool fast_weights;
>         u8 parallel_mode;
> +       u8 ifm_upscale;
>         struct dma_state dma;
>         struct buffer scale[2];
>         struct buffer weight[4];
> @@ -402,6 +403,11 @@ static int feat_matrix_validate(struct ethosu_device=
 *edev,
>                     !cmd_state_reg_is_set(st, NPU_SET_IFM_PRECISION) ||
>                     !cmd_state_reg_is_set(st, NPU_SET_IFM_DEPTH_M1))
>                         return -EINVAL;
> +               if (st->ifm_upscale &&
> +                   (!cmd_state_reg_is_set(st, NPU_SET_KERNEL_STRIDE) ||
> +                    feat_matrix_chained(edev, fm) ||
> +                    (st->ifm.stride_kernel & (BIT(0) | BIT(1) | BIT(6) |=
 BIT(9)))))
> +                       return -EINVAL;
>                 if (feat_matrix_chained(edev, fm))
>                         return 0;
>                 if (!cmd_state_reg_is_set(st, NPU_SET_IFM_WIDTH0_M1) ||
> @@ -745,6 +751,11 @@ static int calc_sizes_resize(struct drm_device *ddev=
,
>         u64 len;
>         int ret;
>
> +       if (st->ifm_upscale !=3D NPU_IFM_UPSCALE_NONE ||
> +           feat_matrix_chained(edev, &st->ofm) ||
> +           FIELD_GET(NPU_OFM_TRANSPOSE_MASK, st->ofm.precision))
> +               return -EINVAL;
> +
>         if (!cmd_state_reg_is_set(st, NPU_SET_KERNEL_WIDTH_M1) ||
>             !cmd_state_reg_is_set(st, NPU_SET_KERNEL_HEIGHT_M1) ||
>             !cmd_state_reg_is_set(st, NPU_SET_OFM_BLK_WIDTH_M1) ||
> @@ -811,6 +822,19 @@ static int weight_streams(struct ethosu_device *edev=
, struct cmd_state *st,
>         return 0;
>  }
>
> +static u32 ifm_upscale_coord(u32 coord, u8 mode)
> +{
> +       switch (mode) {
> +       case NPU_IFM_UPSCALE_NONE:
> +               return coord;
> +       case NPU_IFM_UPSCALE_NEAREST:
> +       case NPU_IFM_UPSCALE_ZEROS:
> +               return coord / 2;
> +       }
> +
> +       return 0;
> +}
> +
>  static int buffer_size(struct ethosu_validated_cmdstream_info *info,
>                        struct cmd_state *st, struct buffer *buf, s8 regio=
n,
>                        u16 region_cmd, u16 base_cmd, u16 length_cmd, bool=
 inactive)
> @@ -871,6 +895,8 @@ static int calc_sizes(struct drm_device *ddev,
>
>                 if (ifm_height < 0 || ifm_width < 0)
>                         return -EINVAL;
> +             height =3D ifm_upscale_coord(height, st->ifm_upscale);
> +             width =3D ifm_upscale_coord(width, st->ifm_upscale);

The elementwise pseudocode in the U85 TRM (3.10.6) asserts that
NPU_SET_IFM_UPSCALE.mode is none, so I don't think upscaling is defined
for elementwise. Should this be rejected instead of halving the bounds?

Regards,

Tomeu

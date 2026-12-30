Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C26606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 21:50:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZDuX4+Oc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DA5B110E864;
	Wed, 30 Dec 2026 21:50:47 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6CCBE10F06A
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 21:50:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C7BAC600EA
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 21:50:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CF471F000DA;
 Wed, 30 Dec 2026 21:50:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798667440;
 bh=dg2feaEyvaS8xQjFp+a0wmUxIdpoQhQQSKpAWiAnnvw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ZDuX4+OcBaXLyJw12PyAt4qQXq+6SM+4O1u4NZ5zy1Se1rQ1mSKF99SEvwHED7La1
 1reUg2pO9tG075NhytR+7bz8/QJGeGDP5wcMz88PfTXddknwHkwnn602iXN0PpjQ4A
 1c7QzPYWV3ArQvLaIT1WnG7Ci2MR6h6cxfCrU6KISlpMP/2JN5eywtnjuiab16VPw5
 0HFdVgXhOidMBQ0QzOfmVV9mIgS+fyy0ciSbvcohH38Oae8XBs35C7uxGXVQsC0q54
 +LlAooVNy7FiIU3mQj9zdejMiUTlrQUGk0O2cYe5nDZp79MtnZU7MhRsf0sk2fG54Y
 rfRVYAKyOyLJg==
Message-ID: <sashiko-outbox-293346@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 17/20] accel: ethosu: Require active weight streams
 setup
To: =?utf-8?b?Um9iIEhlcnJpbmcgKEFybSk=?= <robh@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261230-ethosu-fixes-v6-17-3251e7b58fc2@kernel.org>
References: <20261230-ethosu-fixes-v6-0-3251e7b58fc2@kernel.org>
 <20261230-ethosu-fixes-v6-17-3251e7b58fc2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 21:50:40 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] accel/ethosu: unvalidated upper bits in NPU_SET_WEIGHT_FORMAT
  param
- [Medium] accel/ethosu: fast_weights skips NPU_OP_DEPTHWISE secondary
  stream checks
--

commit 74f78bfa14f7d31b962be5217f7e1ed293538e97
Author: Rob Herring (Arm) <robh@kernel.org>

accel: ethosu: Require active weight streams setup

This commit derives the active weight and scale stream count from
PARALLEL_MODE on U65 and NPU configuration or WEIGHT_FORMAT on U85.
Active streams must be explicitly configured or zero-length, while
inactive streams are skipped.

> diff --git a/drivers/accel/ethosu/ethosu_gem.c b/drivers/accel/ethosu/eth=
osu_gem.c
> index 1946c97244572..720517aade32a 100644
> --- a/drivers/accel/ethosu/ethosu_gem.c
> +++ b/drivers/accel/ethosu/ethosu_gem.c

[ ... ]

> @@ -786,19 +788,47 @@ static int calc_sizes_resize(struct drm_device *dde=
v,
>  	return 0;
>  }
> =20
> +static int weight_streams(struct ethosu_device *edev, struct cmd_state *=
st,
> +			  u8 *streams)
> +{
> +	if (ethosu_is_u65(edev)) {
> +		if (FIELD_GET(CONFIG_MACS_PER_CC_MASK, edev->npu_info.config) =3D=3D
> +		    NPU_MACS_PER_CC_256) {
> +			*streams =3D 1;
> +			return 0;
> +		}
> +
> +		if (!cmd_state_reg_is_set(st, NPU_SET_PARALLEL_MODE))
> +			return -EINVAL;
> +
> +		*streams =3D st->parallel_mode + 1;
> +	} else if (st->fast_weights) {
> +		*streams =3D 1;
> +	} else {
> +		*streams =3D 1 << FIELD_GET(CONFIG_NUM_WD_MASK,
> +					   edev->npu_info.config);
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Can setting NPU_SET_WEIGHT_FORMAT to fast weights skip secondary weight
stream validation for NPU_OP_DEPTHWISE?

calc_sizes() calls weight_streams() for both NPU_OP_CONV and
NPU_OP_DEPTHWISE, so st->fast_weights reduces streams to 1 and skips
bounds checks on weight[1..3].

On Ethos-U85, fast weights mode is for standard convolutions; if
hardware ignores it on NPU_OP_DEPTHWISE and reads all decoders,
unchecked WEIGHT1/2/3 registers could trigger out-of-bounds DMA reads.

Should NPU_OP_DEPTHWISE reject st->fast_weights or validate all
CONFIG_NUM_WD_MASK decoders?

[ ... ]

> @@ -1138,6 +1192,10 @@ static int ethosu_gem_cmdstream_copy_and_validate(=
struct drm_device *ddev,
>  					(param & 0x3) + 2 : 0;
>  			}
>  			break;
> +		case NPU_SET_WEIGHT_FORMAT:
> +			if (!ethosu_is_u65(edev))
> +				st.fast_weights =3D param & BIT(0);
> +			break;
>  		case NPU_SET_IFM_PAD_TOP:
>  			st.ifm.pad_top =3D param & 0x7f;
>  			break;

[Severity: Medium]
Should NPU_SET_WEIGHT_FORMAT reject non-zero upper bits in param?

The raw command word is copied verbatim into bocmds[i], while this
handler only checks bit 0 to set st.fast_weights.

If Ethos-U85 hardware decodes the full param field instead of ignoring
upper bits, an odd value like 0x3 skips bounds checks on weight[1..3]
while hardware still reads unchecked WEIGHT1/2/3 registers.

Rejecting param & ~BIT(0) with -EINVAL would match
NPU_SET_PARALLEL_MODE.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-ethosu-fix=
es-v6-0-3251e7b58fc2@kernel.org?part=3D17

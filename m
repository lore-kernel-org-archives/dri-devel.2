Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01A48606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 06:09:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=La58EgDP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3EC6B10E599;
	Thu, 24 Dec 2026 06:09:14 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D9CFF10E599
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:09:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 766334113B;
 Thu, 24 Dec 2026 06:09:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3DD81F000D9;
 Thu, 24 Dec 2026 06:09:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798092547;
 bh=0o2iH7Yln0teLBd75UQpIk1EAA1eA+wTVYN3ZjiXhew=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=La58EgDPQl/Osmaw3R2G3SjmKjFycusby2wbDgEe17uQAolRtQAIBe++sYQApX9+0
 Phlvckyj7j6ZNy2amkbQDWVvHRdGC6CfbMg3T07jazYwDWHBxG8lwOHDPxqKK25BHd
 OkLM05VKM2CzZWbeRilXyj/y7JIEKnhJ05K9K2tXbq1hF7ze6nKcHzFQ+86XAFwMHa
 RMp3jzwUbEjlImbfE2Knnnp+0dCliWGLhNFwgM+TcVYGOux51caOJvKrcuk+CviO8s
 Eguc6H84f1z5nn8SWb6A3Gqer/31XqrB1FnBoc5hzKWVI0ikfhxJuc8I3CpmshH9l6
 mNyfvawQqLoDQ==
Message-ID: <sashiko-outbox-286912@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 15/25] drm/msm/dcp: Add DCP encoder
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-15-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-15-cc623f1deaa0@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 06:09:06 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/msm/dcp: dcp_encoder_init() duplicates
  drmm_plain_encoder_alloc()
--

commit 36a276ba0cc23f658b23122d70e71cab3c993a3f
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm/dcp: Add DCP encoder

This commit adds dcp_encoder_init() to allocate and initialize a managed
struct drm_encoder for connecting a DCP CRTC to its output bridge.

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_encoder.c b/drivers/gpu/drm/msm/=
dcp/dcp_encoder.c
> new file mode 100644
> index 0000000000000..e7a64c960bdc9
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/dcp_encoder.c

[ ... ]

> +struct drm_encoder *dcp_encoder_init(struct drm_device *dev, int enc_typ=
e)
> +{
> +	struct drm_encoder *encoder;
> +	int ret;
> +
> +	encoder =3D drmm_kzalloc(dev, sizeof(*encoder), GFP_KERNEL);
> +	if (!encoder)
> +		return ERR_PTR(-ENOMEM);
> +
> +	ret =3D drmm_encoder_init(dev, encoder, NULL, enc_type, "encoder%d",
> +				dev->mode_config.num_encoder);
> +	if (ret)
> +		return ERR_PTR(ret);
> +
> +	return encoder;
> +}

[Severity: Low]
Can callers use drmm_plain_encoder_alloc() directly instead of adding
dcp_encoder_init()?

drmm_plain_encoder_alloc() in include/drm/drm_encoder.h already allocates
a plain struct drm_encoder with drmm_kzalloc() and initializes it via
__drmm_encoder_init(), returning an ERR_PTR() on failure.

Passing NULL for the name also lets __drm_encoder_init() generate the
standard default name instead of formatting "encoder%d" from
dev->mode_config.num_encoder.  With no driver-private state or ops,
callers can use drmm_plain_encoder_alloc(dev, NULL, enc_type, NULL).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-jshekhar-d=
cp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com?part=3D15

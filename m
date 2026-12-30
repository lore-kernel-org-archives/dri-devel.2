Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D6A7606A683
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:24:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAXWuTII
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CDBC710E604;
	Wed, 30 Dec 2026 06:24:35 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AB8BD10E604
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:24:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7DA7C441BD;
 Wed, 30 Dec 2026 06:24:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E78DB1F000D9;
 Wed, 30 Dec 2026 06:24:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798611869;
 bh=wfGsvofljEMs1HOLdi5X+GCFt6dwb0cY3J006oAae3Y=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=cAXWuTIIfvhpu2uVQx/soD/ufQxpGjIoqLqOKKblfhu4y/zDFPnIdc3tvz+vmqL8p
 51EVFSUkR0xGbgLqeopAZiBCDzR94o3ZSjtSjOBhXcWyw8bnK2vPp07CzxzQAGGHJO
 WT2mnpn3IHFe00qWL1AFeP7JO6NaBKXiddft8lsdzwIWGib28m760m33qYw0GwgOZw
 PWaxfbkwL9lHazS/MXSOobgnY5jO+b0URWDMlFQrAF2xmdiAXsoHGRx3vVsUneDqeR
 pfYJA+HtUv8VwG0puXOhgQvsnGetIbzT09NLLuifn9xvQJ27V3WxwoEB5B/Y/N5aR7
 TlBVkuyRtYuWA==
Message-ID: <sashiko-outbox-292344@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 15/25] drm/msm/dcp: Add DCP encoder
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-15-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
 <20261230-jshekhar-dcp-v4-v5-15-a036104d5bbf@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 06:24:28 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/msm/dcp: dcp_encoder_init() duplicates
  drmm_plain_encoder_alloc()
--

commit a77b29a7562c90fe5a990e80b4f6da3895ede796
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm/dcp: Add DCP encoder

This commit adds a DCP encoder helper to allocate and initialize a
managed DRM encoder for connecting a DCP CRTC to its output bridge, and
wires it into the MSM display Makefile.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_encoder.c b/drivers/gpu/drm/msm/=
dcp/dcp_encoder.c
> new file mode 100644
> index 0000000000000..e7a64c960bdc9
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/dcp_encoder.c
> @@ -0,0 +1,29 @@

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

drmm_plain_encoder_alloc(dev, NULL, enc_type, NULL) already performs
the same drmm_kzalloc() and drmm_encoder_init() sequence for a plain
struct drm_encoder with NULL funcs.

Passing NULL for the name also lets __drm_encoder_init() generate the
standard name from the encoder type and object ID instead of reading
dev->mode_config.num_encoder directly to format "encoder%d".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-jshekhar-d=
cp-v4-v5-0-a036104d5bbf@oss.qualcomm.com?part=3D15

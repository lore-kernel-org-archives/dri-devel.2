Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6729606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 21:11:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KXfwYqX4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F0BD112526;
	Wed,  2 Dec 2026 21:11:22 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 995A510E50F
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 21:11:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6618762415;
 Wed,  2 Dec 2026 21:11:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88A621F000C1;
 Wed,  2 Dec 2026 21:11:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796245873;
 bh=bdFHYrBjcDBmHp6jYtISNvcSzYiNdYyRomYwRKt5Y4Q=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=KXfwYqX4j0of0dgTr5m3dLFYW+UbFOBz25lFvJSMjSBz9oaPt7ErGAUea+HdaBMTQ
 D4avghHWaUb2CWqnfPrygBXpGQM2bgQdOP0lS5gbQiLFVjt8U837+kIAiQzad6514y
 /2pnPKd001arEU5jxqJAtX5H7lfrg2piyNb1KO4yGWoIIeSNWSzNDFZQEyHytadHLt
 bUeY/rmXKRdHYAqrN2L2J382Io0hmsOSjostXGCx2U4B8h3z1AbjP2J7Ohk4CkhT0k
 34vS5o6tygRKjZKvQl+QtgbiZbQOSnndQu+FEBnpqczzq1eU7phKXkxDMH+00Fb9Lf
 QT0Amn8hie6RA==
Message-ID: <sashiko-outbox-246620@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH V1] accel/amdxdna: Downgrade user triggered error
 messages to debug
To: "Lizhi Hou" <lizhi.hou@amd.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261202210255.3268104-1-lizhi.hou@amd.com>
References: <20261202210255.3268104-1-lizhi.hou@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 21:11:13 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] accel/amdxdna: callers of aie2_query_status() and telemetry
  still log XDNA_ERR
- [Low] accel/amdxdna: hwctx init callers still log XDNA_ERR on user
  argument errors
- [Low] accel/amdxdna: missed user-triggered XDNA_ERR logs in aie2_ctx
  and aie4_ctx
--

commit fd97c1b6e4406ad375e1432c6e04b4230da9f6c0
Author: Lizhi Hou <lizhi.hou@amd.com>

accel/amdxdna: Downgrade user triggered error messages to debug

This commit downgrades error messages triggered by invalid user space
ioctl arguments from XDNA_ERR to XDNA_DBG across the amdxdna driver.

> diff --git a/drivers/accel/amdxdna/aie2_ctx.c b/drivers/accel/amdxdna/aie=
2_ctx.c
> index 582e171b5fd73..f1396d7feff5b 100644
> --- a/drivers/accel/amdxdna/aie2_ctx.c
> +++ b/drivers/accel/amdxdna/aie2_ctx.c
> @@ -548,7 +548,7 @@ static int aie2_hwctx_col_list(struct amdxdna_hwctx *=
hwctx)
> =20
>  	hwctx->num_col =3D hwctx->num_tiles / ndev->aie.metadata.core.row_count;
>  	if (!hwctx->num_col || hwctx->num_col > ndev->total_col) {
> -		XDNA_ERR(xdna, "Invalid num_col %d", hwctx->num_col);
> +		XDNA_DBG(xdna, "Invalid num_col %d", hwctx->num_col);
>  		return -EINVAL;
>  	}

[Severity: Low]
When aie2_hwctx_col_list() rejects an invalid user num_tiles here (or when
aie4_hwctx_umq_init() rejects an invalid or undersized umq_bo handle), do t=
he
callers still log XDNA_ERR?  aie2_hwctx_init() logs XDNA_ERR("Create col li=
st
failed, ret %d", ret) and amdxdna_drm_create_hwctx_ioctl() logs XDNA_ERR("I=
nit
hwctx failed, ret %d", ret) whenever hwctx_init() fails, so bad user argume=
nts
to DRM_IOCTL_AMDXDNA_CREATE_HWCTX still produce error-level log messages.

> @@ -953,7 +953,7 @@ static int aie2_hwctx_cu_config(struct amdxdna_hwctx =
*hwctx, void *buf, u32 size
>  		return -EINVAL;
> =20
>  	if (hwctx->cus) {
> -		XDNA_ERR(xdna, "Not support re-config CU");
> +		XDNA_DBG(xdna, "Not support re-config CU");
>  		return -EINVAL;
>  	}
> =20
> diff --git a/drivers/accel/amdxdna/aie2_message.c b/drivers/accel/amdxdna=
/aie2_message.c
> index d95a18af9b091..078a53586e844 100644
> --- a/drivers/accel/amdxdna/aie2_message.c
> +++ b/drivers/accel/amdxdna/aie2_message.c
> @@ -402,14 +402,14 @@ int aie2_query_status(struct amdxdna_dev_hdl *ndev,=
 char __user *buf,
> =20
>  	if (buf_sz < resp.size) {
>  		ret =3D -EINVAL;
> -		XDNA_ERR(xdna, "Bad buffer size. Available: %u. Needs: %u", buf_sz, re=
sp.size);
> +		XDNA_DBG(xdna, "Bad buffer size. Available: %u. Needs: %u", buf_sz, re=
sp.size);
>  		goto fail;
>  	}
> =20
>  	size =3D min(size, resp.size);
>  	if (copy_to_user(buf, buff_addr, size)) {
>  		ret =3D -EFAULT;
> -		XDNA_ERR(xdna, "Failed to copy NPU status to user space");
> +		XDNA_DBG(xdna, "Failed to copy NPU status to user space");
>  		goto fail;
>  	}
> =20
> @@ -452,14 +452,14 @@ int aie2_query_telemetry(struct amdxdna_dev_hdl *nd=
ev,
> =20
>  	if (buf_sz < resp.size) {
>  		ret =3D -EINVAL;
> -		XDNA_ERR(xdna, "Bad buffer size. Available: %u. Needs: %u", buf_sz, re=
sp.size);
> +		XDNA_DBG(xdna, "Bad buffer size. Available: %u. Needs: %u", buf_sz, re=
sp.size);
>  		goto free_buf;
>  	}
> =20
>  	size =3D min(size, resp.size);
>  	if (copy_to_user(buf, addr, size)) {
>  		ret =3D -EFAULT;
> -		XDNA_ERR(xdna, "Failed to copy telemetry to user space");
> +		XDNA_DBG(xdna, "Failed to copy telemetry to user space");
>  		goto free_buf;
>  	}

[Severity: Low]
Should the callers aie2_get_aie_status() and aie2_get_telemetry() in
drivers/accel/amdxdna/aie2_pci.c also downgrade or drop their XDNA_ERR logs
when aie2_query_status() and aie2_query_telemetry() fail?  Both callers sti=
ll
unconditionally log XDNA_ERR on any non-zero return, so a bad user buffer
pointer, an undersized telemetry buffer, or an invalid header->type will st=
ill
log at error level.

> diff --git a/drivers/accel/amdxdna/aie4_ctx.c b/drivers/accel/amdxdna/aie=
4_ctx.c
> index 7904e05ca8269..175f431ee6424 100644
> --- a/drivers/accel/amdxdna/aie4_ctx.c
> +++ b/drivers/accel/amdxdna/aie4_ctx.c

[ ... ]

> @@ -800,7 +800,7 @@ static int validate_cmd_abo(struct amdxdna_dev *xdna,=
 struct amdxdna_gem_obj *cm
>  		u64 dtrace_buf =3D READ_ONCE(dpu->dtrace_buffer);
> =20
>  		if (upper_32_bits(dtrace_buf) > U16_MAX) {
> -			XDNA_ERR(xdna, "Invalid dtrace buffer address 0x%llx", dtrace_buf);
> +			XDNA_DBG(xdna, "Invalid dtrace buffer address 0x%llx", dtrace_buf);
>  			return -EINVAL;
>  		}
>  	} else {
> @@ -809,11 +809,11 @@ static int validate_cmd_abo(struct amdxdna_dev *xdn=
a, struct amdxdna_gem_obj *cm
>  			u64 dtrace_buf =3D READ_ONCE(dpu[i].dtrace_buffer);
> =20
>  			if (uci >=3D HSA_MAX_LEVEL1_INDIRECT_ENTRIES) {
> -				XDNA_ERR(xdna, "Invalid uc index %u", uci);
> +				XDNA_DBG(xdna, "Invalid uc index %u", uci);
>  				return -EINVAL;
>  			}
>  			if (upper_32_bits(dtrace_buf) > U16_MAX) {
> -				XDNA_ERR(xdna, "Invalid dtrace buffer address 0x%llx", dtrace_buf);
> +				XDNA_DBG(xdna, "Invalid dtrace buffer address 0x%llx", dtrace_buf);
>  				return -EINVAL;
>  			}
>  		}

[Severity: Low]
Were a few adjacent user-input checks in aie4_ctx.c and aie2_ctx.c missed? =
 In
aie4_ctx.c, the identical upper_32_bits(dtrace_buf) > U16_MAX check in
fill_direct_pkt() still uses XDNA_ERR (reachable if user space modifies the
shared command BO after validate_cmd_abo()).  In aie2_ctx.c, the !hwctx->nu=
m_tiles
check in aie2_hwctx_col_list() and the !config->num_cus and total_size > si=
ze
checks in aie2_hwctx_cu_config() also still log with XDNA_ERR.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202210255.3268=
104-1-lizhi.hou@amd.com?part=3D1

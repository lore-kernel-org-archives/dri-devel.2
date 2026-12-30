Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1253B606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:24:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=czw9LQqe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7248A10E601;
	Wed, 30 Dec 2026 06:24:05 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 67EF710E601
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:23:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 520024419B;
 Wed, 30 Dec 2026 06:23:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1B801F000D9;
 Wed, 30 Dec 2026 06:23:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798611833;
 bh=aejd6b0Qr5Q5Wsn23WjtAGLWleE2aS3+9ZBOUQsHows=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=czw9LQqeWFyTYjz+yaJYts3tIq2IMd6b4XkFXoUn3uhwttpkyjXkWx6JuhzcMU7F0
 SnJCibF4cyKC2kOalhP1ICaCutpLKGWmbu3yCEyWeafuWRKHOS5MG6ovEDXkye7VDq
 DDPzcP8YM6Rlhz6J3Cn0pZBqB8OhRTGsfVZgcF3c10AUyANMsBRQE5yfZ5Vdw4m3sl
 6WsABZMHZ+YaEuA4nXURXNGtYZmoMxIdTa896HY+5YVm3FtIRDs9qC/nbgqkiBUY+L
 O2ed3a+CDzAdX0HsdJB+/aa/lmNeZtPQyQ/k+uIzPgkf09WSJGOaugdVfolopUghoC
 za1Eogcjgw1kw==
Message-ID: <sashiko-outbox-292343@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 05/25] drm/msm/dcp: Add HFI device definitions
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-5-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
 <20261230-jshekhar-dcp-v4-v5-5-a036104d5bbf@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 06:23:52 +0000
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
- [Low] drm/msm/dcp: Use fixed-width u32 instead of C enums in HFI wire
  structs
--

commit 5f5b981622be21e08173308c6575df2698d41009
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm/dcp: Add HFI device definitions

This commit adds the HFI device-level command IDs, property IDs, and
payload structure definitions for the Qualcomm DCP driver.

> diff --git a/drivers/gpu/drm/msm/dcp/hfi/hfi_defs_device.h b/drivers/gpu/=
drm/msm/dcp/hfi/hfi_defs_device.h
> new file mode 100644
> index 0000000000000..c6c8fb556c3ea
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/hfi/hfi_defs_device.h
> @@ -0,0 +1,61 @@

[ ... ]

> +/* Virtualized display-resource configuration. */
> +struct hfi_device_resource_config {
> +	u32 disp_mask;
> +	enum hfi_device_res_state vm_state;
> +	u32 resource_type;
> +	u32 reserved[2];
> +};
> +
> +/* Subsystem-restart event. */
> +enum hfi_device_ssr_event {
> +	HFI_DEVICE_SSR_EVENT_START  =3D 0,
> +	HFI_DEVICE_SSR_EVENT_END  =3D 1,
> +};
> +
> +/* Subsystem-restart information. */
> +struct hfi_device_ssr_info {
> +	enum hfi_subsystem_type subsystem_type;
> +	enum hfi_device_ssr_event ssr_event;
> +	u32 reserved1;
> +	u32 reserved2;
> +};

[Severity: Low]
Should vm_state in struct hfi_device_resource_config, and subsystem_type
and ssr_event in struct hfi_device_ssr_info, use u32 instead of bare enum
types?

HFI payload structs are copied verbatim into firmware command buffers,
where C enum width and signedness are implementation-defined.  Under a
short-enum ABI, these fields shrink to 1 byte, shifting reserved1 and
reserved2 in struct hfi_device_ssr_info and breaking the wire layout.

Using u32 keeps the binary ABI explicit and matches resource_type and the
other HFI wire structs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-jshekhar-d=
cp-v4-v5-0-a036104d5bbf@oss.qualcomm.com?part=3D5

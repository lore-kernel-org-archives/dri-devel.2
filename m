Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 671C9606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 06:10:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dVqxeAwg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C13AC10E7DA;
	Thu, 24 Dec 2026 06:09:55 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 11BD310E7DA
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:09:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 89E1B611F9;
 Thu, 24 Dec 2026 06:09:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D35561F000D9;
 Thu, 24 Dec 2026 06:09:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798092589;
 bh=jiaW09a8QdK3YZG6TjAVC88znkbyq0qDUYaVL5VhOa0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=dVqxeAwgbsbL66Sb/EzN5GoNnc8fTW2rbf7v1f9j1i0fN48WXQQfHUl3x0m4ffII8
 lgQJH4df1Sc6RtbJvJ7hSq/9cAX5NC1gZjwZUc7KIlB8bAfI0JJU3DqtC47K+g+ynL
 kgbybAYqg9ZNRGr7pA4gUqUWICcbTnriQ+gNJudoe5UNdqoqTZnrPL9vdEHm0c4Mc/
 1AIa/2zbUf3AxkgnPGGh0j6B1l41krV1Wf5G+xpOM6xXqnD75n3htzolEIbhZYSGm/
 YWrvxEuH9CIpgbiq13k5lgo0pI5Qz7ocW4xsia/zrSlCqZgU5qy+g7L2dno6LKcBhR
 fmz063C6wK/Gg==
Message-ID: <sashiko-outbox-286915@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 05/25] drm/msm/dcp: Add HFI device definitions
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-5-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-5-cc623f1deaa0@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 06:09:48 +0000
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
- [Low] drm/msm/dcp: Use fixed-width u32 instead of C enums in HFI wire
  structs
--

commit e9c9c061b4bbbcbab851c965188add6f94c98ea6
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm/dcp: Add HFI device definitions

This commit adds the HFI device-level command IDs, property IDs, and
payload structures used to query DCP firmware capabilities and manage
display resources.

> diff --git a/drivers/gpu/drm/msm/dcp/hfi/hfi_defs_device.h b/drivers/gpu/=
drm/msm/dcp/hfi/hfi_defs_device.h
> new file mode 100644
> index 0000000000000..c6c8fb556c3ea
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/hfi/hfi_defs_device.h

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
and ssr_event in struct hfi_device_ssr_info, use fixed-width u32 instead
of bare C enum types?

The width and signedness of a C enum are implementation-defined.  Under
-fshort-enums, these small enums shrink to 1 byte, changing padding and
shifting subsequent fields in the firmware wire layout.

Other HFI wire structs, including the adjacent resource_type field and
struct hfi_plane_buff.format in hfi_defs_common.h, use u32 for
enum-backed fields.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-jshekhar-d=
cp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com?part=3D5

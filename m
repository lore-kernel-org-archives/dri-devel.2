Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EA54606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:34:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VIbJr6s4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5141410E41B;
	Fri, 18 Dec 2026 10:34:06 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E454110E41B
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:33:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A0305454BF;
 Fri, 18 Dec 2026 10:33:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 705921F000D9;
 Fri, 18 Dec 2026 10:33:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797590039;
 bh=P2BSmTYkkjRmCy1OwwTe3JI0FDA7qyr8+l8u8y6RXZ4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=VIbJr6s4IE6b9StFyS7QeV8I7pj9RI+u2VG4vAq6QDI8T25bI+LreLIUMhAJwFvQE
 qWgdc9KFtM+0jw9axSnX6oOb/CdUuFNsdX2BhkDvSOHVRHEf0F92oDZVYJVAEUwd5v
 TgZf4QEY0qFGSJupf5y5lIUWlpSbdKGsDtt449yH2xtqkpQnnDWl48m5eT8vbac+lw
 YEHPNhvWY3t4mBmRBjuumOhQu21J19v289k33MCg4Z2biCa1Rc3fPzk2siWhMYI501
 wB1ZS/V+T1jGR3OvlI6hDKCadvsXmikyG2jr8yFlOpytm2s6sTT5cnEJXch2xAkUoj
 k32vj5JBl1Uvg==
Message-ID: <sashiko-outbox-277330@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/imagination: Add IMG BXE-2-32 as EXPERIMENTAL
To: "Iker Pedrosa" <ipedrosa@redhat.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-b4-powervr-rogue-experimental-v1-1-9139831c19e9@redhat.com>
References: <20261218-b4-powervr-rogue-experimental-v1-1-9139831c19e9@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 10:33:59 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/imagination: missing MODULE_FIRMWARE for IMG BXE-2-32
  (36.29.52.182)
--

commit 67a778c72041dd37f09bcc9aa7f6b43e7475c22c
Author: Iker Pedrosa <ipedrosa@redhat.com>

drm/imagination: Add IMG BXE-2-32 as EXPERIMENTAL

This commit adds the IMG BXE-2-32 GPU (BVNC 36.29.52.182) to
pvr_gpu_support_level() as PVR_GPU_EXPERIMENTAL so it can be probed when
exp_hw_support is enabled.

> diff --git a/drivers/gpu/drm/imagination/pvr_device.c b/drivers/gpu/drm/i=
magination/pvr_device.c
> index 992509d95d289..9186f3df10c69 100644
> --- a/drivers/gpu/drm/imagination/pvr_device.c
> +++ b/drivers/gpu/drm/imagination/pvr_device.c
> @@ -536,6 +536,9 @@ pvr_gpu_support_level(const struct pvr_gpu_id *gpu_id)
>  	case PVR_PACKED_BVNC(36, 53, 104, 796):
>  		return PVR_GPU_SUPPORTED;
> =20
> +	case PVR_PACKED_BVNC(36, 29, 52, 182):
> +		return PVR_GPU_EXPERIMENTAL;

[Severity: Low]
Should drivers/gpu/drm/imagination/pvr_drv.c also declare
MODULE_FIRMWARE("powervr/rogue_36.29.52.182_v1.fw")?

When exp_hw_support is enabled, pvr_request_firmware() requests
powervr/rogue_36.29.52.182_v1.fw via pvr_build_firmware_filename(). Every
other BVNC listed in pvr_gpu_support_level() has a matching
MODULE_FIRMWARE() entry in pvr_drv.c.

Without it, modinfo omits the firmware path, so initramfs generators will
not bundle the blob and probing from an initramfs fails in
pvr_request_firmware() with -ENOENT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-b4-powervr=
-rogue-experimental-v1-1-9139831c19e9@redhat.com?part=3D1

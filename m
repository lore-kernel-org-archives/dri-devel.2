Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C421E606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 01:57:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=lSHvDuDw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3A72810E290;
	Mon, 30 Nov 2026 01:57:52 +0000 (UTC)
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5E4E810E290
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 01:57:46 +0000 (UTC)
Received: by www.nmnhosting.com (Postfix, from userid 1000)
 id 01BFA42A36; Mon, 30 Nov 2026 12:57:36 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a; 
 t=1796003857;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc; bh=dXPgO3X+NvfRO207ZIAt695pJoZH8eIsyXIbk4rHb5c=;
 b=lSHvDuDwq5Nams7K3fNipny+HvMSPIfQAVZvdX2YJDl3D4felN+YitVHH7k7pSTO8MT6NQ
 UIQSZyEzxCHnmGPOjVlwCH4WeOCgHaXVNlEKINR3+/sC0sbyeuDjNGqq5kEqrWGgF64kQA
 FnqfEiSnJPO95Tb6rBrDVhJfzqYQSHl7G/Idtlkn6egk6jVPZtMQyUvQhfkmro0PJ4oMyA
 YfMfRjKlR04DjLTkqiNfyEfjfI7H8vroidMBeN2VGYi2kLziVMtpK1sxhXSfqZPPAB6V8T
 F/FFNCysryqJuPTRvaHf6j9a9fJ3MawnbV4wCIZ5yZjxiSuubIBqa6iBHKIs4A==
X-GPT-Reason: legitimate_personal_business_communication. The
 email is a technical inquiry regarding open-source firmware (GPL-3.0)
 for PowerVR GPUs, which is a highly specific and relevant topic
 for a personal/professional mailbox. The sender domain (d-silva.org)
 matches the recipient's domain (@d-silva.org), indicating a personal/trusted
 communication. The content contains no urgency, no malicious links
 (the only URL is to a legitimate github.com repository), and no
 marketing/scam indicators; it is a standard technical discussion
 about Linux kernel drivers and firmware paths.
From: Alastair D'Silva <alastair@d-silva.org>
To: dri-devel@lists.freedesktop.org
Cc: imagination@lists.freedesktop.org,
 Alessio Belle <alessio.belle@imgtec.com>,
 Luigi Santivetti <luigi.santivetti@imgtec.com>
Subject: [RFC] drm/imagination: Separate firmware path for open-source PowerVR
 firmware
Message-Id: <20261130015737.01BFA42A36@www.nmnhosting.com>
Date: Mon, 30 Nov 2026 12:57:36 +1100 (AEDT)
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Hi all,

I am working on a clean-room, open-source (GPL-3.0-or-later) firmware
project for PowerVR Rogue MIPS GPUs (tested on BXM-4-64 MC1, BVNC
36.56.104.183, Allwinner A733) [1]. It builds two firmwares:

  1. A drop-in firmware implementing the upstream `powervr` ABI
     (passes Vulkan compute, 3D, ZLS, MRT, and TQ_3D tests with Mesa).
  2. An experimental vendor-neutral control-plane firmware with its own
     DRM driver and Mesa winsys, reserving the top-level `libregpu/`
     namespace (`libregpu/libregpu_rogue_<bvnc>.bin`).

To submit the drop-in binary to `linux-firmware` without colliding with
Imagination's `powervr/rogue_<bvnc>_v1.fw` namespace, I propose a
separate firmware path in `drivers/gpu/drm/imagination/pvr_fw.c`:

  - `powervr/libregpu/rogue_<bvnc>_v1.fw`

Expected result: open-source and proprietary firmwares coexist cleanly
in `linux-firmware` and distribution packages. The `powervr` driver can
fall back between paths or select one via a module parameter.

Before sending patches, does this path convention look reasonable to the
PowerVR and DRM maintainers? Feedback on whether the vendor-neutral
firmware direction is also of interest is welcome.

[1] https://github.com/LibreGPU/libregpu

Best regards,
Alastair

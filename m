Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C37EB606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 06:52:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z/ckn9yz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2979A10E825;
	Fri, 11 Dec 2026 06:52:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EB09E10E1CF
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:52:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A5A0A4428C;
 Fri, 11 Dec 2026 06:52:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796971952;
 b=iQ2uuGtevBd5tPdIx0nsEpioB4X/43Dz2TN+YrUERZBbMc2/oG2WIMSsM/omLXgECNfA
 6RZr8IXrQxMuVsONNDC1eQJziaTUCaCZP0dwTydglop0/vi/em63eIZ5C1R1BaQAXX4jW
 fR7Rn36OOk46gqWisKzuYuIx6R9v3/Sun7awZUo4M4WUvpG0vLM/neP7vIKAkXd4aJ0zV
 +EkvdE5+5Ineq/SH/IXuv1FRlIUiW8UWLd2iLiwEsSzZKOaiZOyLZiSXjVXvRMBw+deVw
 s990OEWn7Wf1JNY4le1NwAsy1iMjtoYKFAT+diNTTHBeyJH76GwrQjFetrK338IHkeA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796971952;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=YrQeWZOzOw0jn+t5sh0QRC8ZEdTIQisfGlK0cH2A0Z8=;
 b=gDCr6iTn8pKHpJklSwas8I90TaPKvUhc+O8txH7QrxKCf1LeBYNbAsatZn8d5Naxurrx
 usVe5vRg7cik5fcO2ooi1UMpAyq1ffR12ecaB4wxVkP/6TuSqKUUMjXLLT0NonQ5z6kpw
 WPqRFvYxwoEoAEyh317eF0C86c2OdrReTcs1Yw17MWMzHtNs34NtqcuxBLgdsQsxafBgc
 B0BcYhKDci/HyyeeCjlVvhqmKJ5E1spXEQMM9Mcgov72dgiaQTXFjjdM7crNmn6t09l/n
 LoE35fmv88wuBAmzTNi50rViGom4wYz8ufidfxXaIBS5unkeZ0AvLfxCOVubyTPHlMw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 164081F0092B;
 Fri, 11 Dec 2026 06:52:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796971952;
 bh=YrQeWZOzOw0jn+t5sh0QRC8ZEdTIQisfGlK0cH2A0Z8=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=Z/ckn9yz5lFbVAtNHJKy7oIHx+6njg1n2TKvIIKEUifME+2Cpl32675yfGEELc2gZ
 KLEA26dLj5ih0qBtUj5Sbk9xdTWd7XSDEohmnAJWaXpDxKxDHxPoHB27qNsuo+S14n
 br0DNCH/66aW1HFYIWjq7dhSlHotA7ohwWylAU6JpWpM1aCNd1NvMtAAbsZYP5eDuJ
 D2lYoHM6axKkGBgTY9C5TfYuSzvJug6w0muMTNW5LOJKLyQBKb/+7qG+Q7xrYKlJd/
 4JujkEdH6a0rwx88j8QR/fVuerQ9e3+pjo3h3KYo3Tsxds2Mg3i5XPPnD5vhab5vO/
 1T2DA0dVWPIfQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 9C168525A0;
 Fri, 11 Dec 2026 06:52:31 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Subject: [PATCH 6.12.y 0/3] fbdev mode sysfs fixes for 6.12.y
Date: Fri, 11 Dec 2026 06:49:03 +0000
Message-Id: <20261211-fbdev-612-v1-0-b2142570a17f@certik.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAN+cG2sC/z2NwQrCMBBEf6Xs2a1N1BT8leIhyW5tRBLJ1qKU/
 ruJgreZx2NmBeEcWODcrJB5CRJSLEXtGvCTjVfGQKWD7rRRWikcHfGCJaPp9ZFP1B/Id1D8R+Y
 xvL5bA5hW6fYNlx+Xp7uxn+tQNZ0VRpdt9FNFwpHmlO5Y+f5/ANv2AbPAPhGfAAAA
X-Change-ID: 20261211-fbdev-612-6724e5d73dc0
To: stable@vger.kernel.org
Cc: Helge Deller <deller@gmx.de>, Melbin K Mathew <mlbnkm1@gmail.com>, 
 linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796971743; l=1254;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=7FagwaAw3ADLBw4gNhOjN/4fAg1r2Fe0B6YMdXrEHSs=;
 b=8/9lNwYLleXaqfjoleT9RddTAKrE1mvvdDh+3cgUHJqPs4RlvzsgbsN49NhuYYWAMgOW+gKiX
 EUKFoBeg5b3ACsnRaEq8wrF5lhGkbIgcke7vB58hI33KCP75t6d6fHw
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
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
Reply-To: dickson.wu@certik.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Three fbdev fixes for CVE-2026-80580 and CVE-2026-80579, in upstream
order. Upstream tagged them for v7.1+, but 6.18.y already carries all
three (0991aaea7fe5, 383c62676dde, 1e907f2cfa87) and the same mode
sysfs code is in 6.12.y.

1. fbdev: bound mode sysfs output to the sysfs buffer (clean pick)
2. fbdev: clear fb_info->mode before deleting a videomode (clean pick)
3. fbdev: serialize mode sysfs access with lock_fb_info(), context
   adapted for 6.12.y's FB_SYSFS_FLAG_ATTR.

Tested on v6.12.121, details in each patch.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

---
Melbin K Mathew (3):
      fbdev: bound mode sysfs output to the sysfs buffer
      fbdev: clear fb_info->mode before deleting a videomode
      fbdev: serialize mode sysfs access with lock_fb_info()

 drivers/video/fbdev/core/fbmem.c   |  5 +++-
 drivers/video/fbdev/core/fbsysfs.c | 59 ++++++++++++++++++++++++++++++--------
 2 files changed, 51 insertions(+), 13 deletions(-)
---
base-commit: 9d1a0a88d90ae4f45ec1a123b0a20ffd35ae54e4
change-id: 20261211-fbdev-612-6724e5d73dc0

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>



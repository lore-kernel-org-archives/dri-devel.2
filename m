Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E937E606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:35:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XPfMfgSg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DEC1E10F614;
	Tue, 22 Dec 2026 08:35:21 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3BC4610E296
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 14:13:33 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bdbf05de88so8799185e9.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 06:13:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797862412; x=1798467212; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=C/3LdRmT1rZnBEV2PgrQJqgWn6eimP5ko6FdWJzNRlY=;
 b=XPfMfgSgN85DXAncYhfbPA8XG73Z/t4tUMy6fVA71x99C7rJ42YNoMAIHhQsyw5hFh
 j6fnE2uZ/0MwPVX7A+4CVMM/v25ACaXEUKLhHFqguH4Hxd4Vnm4DV16gFs9UTNaU7N/Q
 lDKGYPZ7b7CUbylz8kEEcWBoPw1BqDCWX4Rpv3/cKzbXwawnE7iFll9c2dFIP1CnGtIq
 3/89NhwJQd3+Y5HPwk4ZFp1bbOnFU+suy/Jl61hOK14pcLUcwpwzlrp8/qN/YjXhIsEJ
 E+GrbFB9ppAmVoGejJcXYiPqRyf0M4ju23ZW53uxogCudyuHf0s/YIajtUn8fuNQ4d89
 vsVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797862412; x=1798467212;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=C/3LdRmT1rZnBEV2PgrQJqgWn6eimP5ko6FdWJzNRlY=;
 b=fBBXAv38xk6H9haGEybKUHKc6j5qhLx/WHpTljVT9LtgQ/in1/HHgh+XJ230sufYi/
 C3LndSFkwlwvvtMXHIdESuQpB6caAFi253o9qQ/u1x25xI0t1fDSVvjp6wXswyJBPZgD
 hIPa34DP6arkVfcH4X94GYtzVpUhy0XE+FduEh89rTxnvQ2rypqRkA/6gJgP99Mg78Xn
 BcHR6/XY54hO13oaExiNCx6mF3DiWOBBXfnKCruaIqKxro4w2MYz0zV21eILDbwYzNHQ
 e9Ed5DqklYiwDpC0YXlTW9910iyE3v0EDxYXrnYi3EaIuJ0ojPp4aMAMZyAbyxCuHdy1
 dAGw==
X-Forwarded-Encrypted: i=1;
 AL+hErFUhS+Co17JOi1yXCnekVhCMs/XrkMGyDVpw9LQ3jOtqXDuKommt6d8V1aGEhPrQaOSjfOU9WQHqD8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFOp1zR920ErWZtkjwpRIPxgGtgkniuaNQYreurhMoVnTd5DRA6
 rt8dQ4zaBgnibAv9vwclBRuDaUO6Epir6aiw9O1tF/8hOCzU4ykhqgtY
X-Gm-Gg: AZFdTZdNMS1E8b5uKxujfjRUdRB417wUVdqXOhnjRW3DCTIhA0tmqs0Col8NvkE8V0L
 JDNyjqisk6MFlJy25Ym5qp8NLlotLIj0BIL/cjI9mzVH01uXzOsmRuywRiGE7dKvmdU+2xtvJW3
 9PUL0Gz2s+ygboObB0aFY1l4/K/5Pqgu41w3c8cwHsBfQpdYcOF0xoN7OwV3d3muvS91tEeE6yz
 eOaF+SDCfuIMArnbL60LfqLWlxJhB4Ceh/VkelHO6T9bHfcmrXdPj1Th/3/MBjh0TiPgZ7v8AbU
 FgsboClOFs7r12HtaIdaIvtKkKjjiN68H1oeRFUMdaVZNMAihGyS4NNXsG821AsHW+5tupX9lN7
 PFrD4rd2YICHSgr3b6s0QkeLUYOo3ARxGM4O65/aNPLI/PYStNW1Vnktts9P2mdUy5NCGblDtXn
 LtV4yCeMG6B85hO8UMmiaeo7HzHx57pdMiynKlMMRkm3SKhNWxgKl28XnnVJZ2sMWOcj4+q+40+
 hF7JLKJHAPPP5ETUvBnS2YdcPtDZhLZsSvS+j5mlnpT2ARBW8XftEVSa4zPUZJSQZwBWGWV1ahh
 e+g5Kengh/nKTRo1f7Hoz99iDfoe6D0BBKglc1hHnWBFT04gq8u8CIMnqBYkYbSe+cNVSx8/MGY
 HXbaKpigasAOhVHDRWzsM6Lm4lpEHnyT48Ugj2Z4+ggv0jTAm8LO1zrsk6eAs8wbywPx/hJPvs2
 4bB7b0EQ==
X-Received: by 2002:a05:600c:83c8:b0:4bd:8bad:b53a with SMTP id
 5b1f17b1804b1-4bdb2734044mr129956965e9.2.1797862411414; 
 Mon, 21 Dec 2026 06:13:31 -0800 (PST)
Received: from fre3dom.speedport.ip
 (p200300e37f29b01865ced5aaf3d55b65.dip0.t-ipconnect.de.
 [2003:e3:7f29:b018:65ce:d5aa:f3d5:5b65])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eedde09ecdsm17444984f8f.4.2026.12.21.06.13.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 06:13:31 -0800 (PST)
From: Javid Rzayev <javid.rzyv@gmail.com>
To: karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
 dawid.osuchowski@linux.intel.com
Cc: ogabbay@kernel.org, jacek.lawrynowicz@linux.intel.com,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Javid Rzayev <javid.rzyv@gmail.com>, stable@vger.kernel.org
Subject: [PATCH v3] accel/ivpu: Add PCI shutdown callback
Date: Mon, 21 Dec 2026 15:13:25 +0100
Message-ID: <20261221141326.47255-1-javid.rzyv@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 22 Dec 2026 08:34:15 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver has no shutdown callback so when system shuts down or reboots
NPU stays running and PCI core even wakes it first. So when NPU attached
in to VM, after virsh shutdown or a clean poweroff inside the VM, the
host's FLR on the NPU freezes the whole host.

Use the already existing ivpu_remove() as PCI shutdown callback, like
habanalabs does. It is safer and already tested path.

Fixes: 35b137630f08 ("accel/ivpu: Introduce a new DRM driver for Intel VPU")
Cc: stable@vger.kernel.org
Signed-off-by: Javid Rzayev <javid.rzyv@gmail.com>
---
Sorry for the noise with v1 and v2.

Changes in v3:
- Now I use already existing ivpu_remove() as shutdown callback,
  same like habanalabs does, also in my previous tests modprobe -r
  before poweroff always kept host alive
- In v2 reset_lock stayed held after shutdown and it can make
  deadlock in device_shutdown(), Sashiko AI review found it
- v2: https://lore.kernel.org/all/20261220162644.6857-1-javid.rzyv@gmail.com/

Changes in v2:
- I made own shutdown function in ivpu_pm.c after Sashiko AI review
- v1: https://lore.kernel.org/all/20261219011055.6522-1-javid.rzyv@gmail.com/

I tested on my Arrow Lake NPU 8086:ad1d, NPU passed to KVM guest.
With the same guest kernel without this patch (base bc1673beace7)
host hangs. With v3 host is alive 4 out of 4: on host 7.4-rc7 one
poweroff and one virsh shutdown right after host boot, and on host
6.12.122 also one poweroff and one virsh shutdown.

How to reproduce: in the guest run npuload (a small program which
opens /dev/accel/accel0 and creates buffers in a loop) and right
after it poweroff.

 drivers/accel/ivpu/ivpu_drv.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/accel/ivpu/ivpu_drv.c b/drivers/accel/ivpu/ivpu_drv.c
index 2c761a6aa6ca..e52617ab3f62 100644
--- a/drivers/accel/ivpu/ivpu_drv.c
+++ b/drivers/accel/ivpu/ivpu_drv.c
@@ -959,6 +959,7 @@ static struct pci_driver ivpu_pci_driver = {
 	.id_table = ivpu_pci_ids,
 	.probe = ivpu_probe,
 	.remove = ivpu_remove,
+	.shutdown = ivpu_remove,
 	.driver = {
 		.pm = &ivpu_drv_pci_pm,
 	},

base-commit: bc1673beace7c40712458c6811c2a44363e57333
-- 
2.47.3


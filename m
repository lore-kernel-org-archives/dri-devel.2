Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F931606A337
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 11:04:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jtwbG2yq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D5E0410E5D7;
	Sun, 20 Dec 2026 11:04:17 +0000 (UTC)
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com
 [209.85.128.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C603910E4CB
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 01:11:03 +0000 (UTC)
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bc287e4799so25304185e9.3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 17:11:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797642662; x=1798247462; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=11y2DP4x4ZfiCQ5a59FwUTo02IgPBqUmcScSxokwbgo=;
 b=jtwbG2yqBZ3gHYdbCjoacQkvXBGx3B1k++FdNvtL1M799BNfJGJeMu1SyogQR8c+4/
 zliZGm2U79P2V1lU3nChHBgKoKc/Wkva569ncn045iB/WXfrmoV7CVvOp7EuWuwIuNcy
 yhZjAP+q3IFmDwldthK6qtWbFSFKyUW7QdAOUyTe9nCYG6UdVTapLsYcmpTEJyjK6loi
 ryaRnwCkMBD+P6VYZPDLEixtmr3Dcyi1xSQLH88zvBVnYhnuq3Z5OW0ZffkRmQbEYvE7
 fOJhGPpk0EabyKj0eaWKN0z4Oa+Jj5qngM0RjmPRwxn2WMad24i8ta+DAgDbGuUsU+IX
 Ja0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797642662; x=1798247462;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=11y2DP4x4ZfiCQ5a59FwUTo02IgPBqUmcScSxokwbgo=;
 b=AUfpbITHSSynchZOy26F9o0zsn/nYFUvy5owJNeEIHD7WoUbHn5yxVofVLt/hRfy12
 RkE+O6FpzUZ3cCgiDYgg8pid2TNdl6UKErLBeZTE7P+LeJ1DTy/Zo3mbLt0OQDtj3eB+
 QDSZHCILOWZCdjnjsFkvfWysWtv8+bu+5qV/a2KJHizG05hn0ckQCChWRnirFwCZ1tWS
 3r1N/84+F5oT6q1SVkzKSmEay7vfPSG71D8YiXHrIvyM9vL+DgN1Fw92lbAzc9CskuVO
 EAp3Qmloh0iBwvyBfWG+Hq1BiuN2pnPmcjB/27AYAAS0DqpAZPAU2TG2D3yhwdRR1QcY
 vfLQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEzruJkKZ+f9b/Jz6iVKNVMtbfXPCWwFSMAerIweU62WEcSo4oAs1VW/WYaRsrC+L+p8vH8lO00Bec=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFtM9xESWHE6/sVZ8Q4eV0o3GBcOZdhxwZk5p0f+pm+seFhv+Sz
 0l7lk8Ypywet3tKckUhmMat0k8eWsRMCEBcvUXozvD3WkOHTUPokrBbU
X-Gm-Gg: AZFdTZejhAJixuNaRZHdfq3yv27Pvdtg1qjV9OtxhYbkhE3BGZ7NPrzA1Mma3xc15PZ
 3nji78A1CMpKYcclahVG7swn5pCOhTSDVdm4Ohsz2yYCxVWaNu1OZfwZ1qLQbpwFHoQqhJ24/2J
 w0sAMN2GMTIxvi6GI2hwRaXGVJoswXQ8W270kRVY9NHp6TYx9hlJoY43gabBo93DIWZnHbPiW6M
 ExFGyOTa7966gAQagAlXBHxGRICaIHjtOcoza6wCEGBWhx3X6ohOmQ5u3gA4Lrbjm1MEGxON/5j
 esFV1zcDmd/V0w3WE46hAPdBNDtVnmw71AGAYQ5VHOBvtxkvtRDvLutaNBiQU99cX84L5svOOmW
 BHMWkhXbAHXlJ7g7qWLArMSeWZjR0k2MvRwuoQ6IPJ1QeGRvkBIAgF4hWBorM6HwYS7vOGZkT+5
 npoqywYAnwQS2Dc1sin1zftxz094kNF6NF4CjesrDmm6+/tSnZ3l8u37NFqOc3KPqmMn8WA3H7b
 24WKHpTdHQKVHCLBzkezNhnxsfhtKuY+6Bxc9blUukjgnzlzzsJz8AhK8mMwGCL+O8WpF6OHIi3
 FEpcjeROXVBQqL0OGI20PW3+yd+AXk2KhnNO5uBLtqqiLE8prDBUa7nF1+TBXk4X211xpK4eUgA
 9JZGiNja8U4jdpcF/PCDFPF3DitLGp++c/08oeGVpdGSXoav5+zH0fdVeLssWDJ5ug5jkiyMVl4
 2Yx7+5dwI=
X-Received: by 2002:a05:600c:698d:b0:4bd:93a4:5101 with SMTP id
 5b1f17b1804b1-4bdb2565f7bmr785235e9.28.1797642662095; 
 Fri, 18 Dec 2026 17:11:02 -0800 (PST)
Received: from fre3dom.speedport.ip
 (p200300e37f167ad328c929402e3bbe82.dip0.t-ipconnect.de.
 [2003:e3:7f16:7ad3:28c9:2940:2e3b:be82])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee0f4612fsm328363f8f.9.2026.12.18.17.11.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 17:11:01 -0800 (PST)
From: Javid Rzayev <javid.rzyv@gmail.com>
To: karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
 dawid.osuchowski@linux.intel.com
Cc: ogabbay@kernel.org, jacek.lawrynowicz@linux.intel.com,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Javid Rzayev <javid.rzyv@gmail.com>, stable@vger.kernel.org
Subject: [PATCH] accel/ivpu: Add PCI shutdown callback
Date: Sat, 19 Dec 2026 02:10:55 +0100
Message-ID: <20261219011055.6522-1-javid.rzyv@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 20 Dec 2026 11:04:04 +0000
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

The driver has no shutdown callback so
when system shuts down or reboots NPU
stays running and PCI core even wakes it first.
So when NPU attached in to VM, after virsh
shutdown or a clean poweroff inside the VM,
the host's FLR on the NPU freezes the whole host.

Add a new PCI shutdown with the same
stopping steps like ivpu_dev_fini, without freeing
memory. First aborting current jobs, disabling PM
recovery, disabling PM, preparing for reset,
and doing shutdown.

Fixes: 35b137630f08 ("accel/ivpu: Introduce a new DRM driver for Intel VPU")
Cc: stable@vger.kernel.org
Signed-off-by: Javid Rzayev <javid.rzyv@gmail.com>
---
During the testing tool which I created for monitoring
in kubernetes NPU usage in my local Hardware Arrow Lake
NPU 8086:ad1d, host kernel 7.4-rc7 I noticed when KVM guest
shuts down or poweroff it hangs host itself which only
I can restore with hard reset. I tried to check logs
including dmesg but it was not give much info and only way
I found to catch when it happening was video recording.
I did almost 15-20 tests but here exactly last tests with all logs
where with the same kernel without this patch (base bc1673beace7),
the host hangs; with the patch, alive 6 out of 6
(4 with poweroff, 2 with virsh shutdown).

Before writing this I checked how other drivers do shutdown.
habanalabs and qaic call their full remove, i915 and xe have a
separate lighter shutdown. I followed i915/xe and used only the
stopping steps from ivpu_dev_fini, without freeing memory.
If you prefer to call ivpu_remove instead, I can send v2.

How to reproduce: the NPU passed to a KVM guest, then in
the guest npuload (a small program that opens /dev/accel/accel0
and creates buffers in a loop) followed by poweroff right away.

 drivers/accel/ivpu/ivpu_drv.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/accel/ivpu/ivpu_drv.c b/drivers/accel/ivpu/ivpu_drv.c
index 2c761a6aa6ca..571855922ff6 100644
--- a/drivers/accel/ivpu/ivpu_drv.c
+++ b/drivers/accel/ivpu/ivpu_drv.c
@@ -954,11 +954,23 @@ static const struct pci_error_handlers ivpu_drv_pci_err = {
 	.reset_done = ivpu_pm_reset_done_cb,
 };
 
+static void ivpu_pci_shutdown(struct pci_dev *pdev)
+{
+	struct ivpu_device *vdev = pci_get_drvdata(pdev);
+
+	ivpu_jobs_abort_all(vdev);
+	ivpu_pm_disable_recovery(vdev);
+	ivpu_pm_disable(vdev);
+	ivpu_prepare_for_reset(vdev);
+	ivpu_shutdown(vdev);
+}
+
 static struct pci_driver ivpu_pci_driver = {
 	.name = KBUILD_MODNAME,
 	.id_table = ivpu_pci_ids,
 	.probe = ivpu_probe,
 	.remove = ivpu_remove,
+	.shutdown = ivpu_pci_shutdown,
 	.driver = {
 		.pm = &ivpu_drv_pci_pm,
 	},

base-commit: bc1673beace7c40712458c6811c2a44363e57333
-- 
2.47.3


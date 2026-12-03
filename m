Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C716606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 04:21:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqewUwEF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 25E4110E612;
	Thu,  3 Dec 2026 04:21:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA5DC10E3F1;
 Thu,  3 Dec 2026 04:21:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9BC2D60E12;
 Thu,  3 Dec 2026 04:21:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796271690;
 b=1WZeHT6e9MPMg0cMvTfeexiW2KG5T68Ofk4I11O3n6SkCKP0M85E6dvjB51KTGO5btMe
 LTktXddamWAYVntzwlmmdS/lRZWd3xgodDuG/GhMib9AUk3ndufmRvgBGyydubaLU1xWp
 Hb5GctCgh6vbUohi3jIRo8k6YFENaOf1TpGKiY8sYDAYaPNUhP1ReNjIBbUeXi940uNgZ
 YUxWDGxOlPBlDth3F2RA94tu3vPB79qiWOFotwG5nVpYcHqGe6CofWzsfSgeF5z0kqH8T
 p6+w3ZZDMBrKKS3bZZzA5QbnqPtF6PLlyUjeGemjqAYKn2dkK9aPKQgiQqDZ66R3NSA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796271690;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=SUIUxXWQPSvLErBo1qWbwNR/4MzogM04H7MO+EtzVX8=;
 b=I2sDxVNF0ganG6Y8O11H8Ji8ObfuQqEMscP/tvwuYWEdrgU+QLZpgfWJdzWAtgNIY/3U
 0k3Pdd/wmYJKYtVntYg+p/F4giS8ngimS20xuI77CkaxytMRPvRzR474Xuxc+fbOMhdNv
 Z1CvoTL/0lN3jUX8+dhg6Ql+GzioQe0wNo/7D9d79K0kZtuZexwubBU75/O0oqfWBz8Z6
 /YjKwesIYgnPJs/z74SX3dcWE2O6eHcjuOVINiDz43DQi+0fLMBk3ZoCTqLWS6XyY/JV9
 klWYUtfYpmrMDhjjCrdXMGlind4iPOVbuJVjAtDW3GnK+i6rqxMzKIoubZFcH4D0q7w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 671C91F00896;
 Thu,  3 Dec 2026 04:21:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796271690;
 bh=SUIUxXWQPSvLErBo1qWbwNR/4MzogM04H7MO+EtzVX8=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=kqewUwEFVrbSKVKQXi/uSJ593z2O+8YYBjDaHftGuH4cVW+DIzhGewf370JXatqX9
 bsZEnI5+zsQIMVLb0xIqAe/Z+Xd8uDCz0iKGDfP7rogn5JaIgxJ+ezhqRxsOK0sREE
 aPImtvDPCR29y/y1LTKzsYbELgQVsuuUpNau2DGg8dehwWO2JUv+7pLQFaYvo9XZpd
 gV51kw9BsEfBSGgIMpYlxwco/kDg4t1M6zoCQJTyS6RjmaXiaoSR8xpLtJ2y+3LrqN
 lgvnY/mt20iV9Vik0Q8oUhMboC5xCRyn3dPbbsJVgCy9CLgOWgb/p1zHxQ4+dNKhCX
 VU/LVm1ZRoEpg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id E2D9C4F7B9;
 Thu,  3 Dec 2026 04:21:28 +0000 (UTC)
From: Dave Airlie via B4 Relay <devnull+airlied.redhat.com@kernel.org>
Date: Thu, 03 Dec 2026 14:21:12 +1000
Subject: [PATCH v4 2/2] nova-core: only bind to GPUs when explicitly requested
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261203-nova-nouveau-gsp-v4-2-eb3e5e111968@redhat.com>
References: <20261203-nova-nouveau-gsp-v4-0-eb3e5e111968@redhat.com>
In-Reply-To: <20261203-nova-nouveau-gsp-v4-0-eb3e5e111968@redhat.com>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 nova-gpu@lists.linux.dev, Dave Airlie <airlied@redhat.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4830; i=airlied@redhat.com;
 h=from:subject:message-id;
 bh=hPNXYsuSCxZ0jj+hoWi8yNtAQ3/jc+l9wtwC5DG9C4Y=;
 b=owEBbQKS/ZANAwAKAQx081l5xIa+AcsmYgBrEO5HNshFtWGJDhweSxPNNZlrGZjysQ1uS4qGs
 Rs9nLDsJ/GJAjMEAAEKAB0WIQQQptkdobBb0p9t66wMdPNZecSGvgUCaxDuRwAKCRAMdPNZecSG
 vl2bD/0esHHxNdmuqvBqCPS2WjbOkrzcXAxruJ92RJjAKHRU74Jj9raDet+L63AnFc6vfNj9Qa3
 GT7hcohBrlUoqEFti2FRCVtZuFUmefjeaPIwPzgXTx9f/LNK2bjzkM9hgOqgiGlZPadm1bUS88g
 AcJ4/ZBvSfjUPbMJ/iv+MJUeml0ZW5e3MZNCXXQrYhuyyezj0vO6wzlLO0B+z3mHyPiRg5A49dy
 4hcxbEyF+xBK6Pehwq9nsuHdiJBdfOTQvLWqmoBtyIwwYl6Se/uksVmyq4lIwKcClbTkr/W/d5A
 uuLiznTQT3+PfsfZG6aOjQ1HNm4r9IjXPDYzCAoLfvkyztIvdo5x6QGtKc+t0uqfjMojVmx6l+U
 nNFkmp49dnzxyHGBTVM0XIqtrxRg4aDpirpwevtgkP5Kxa1SBvWVj8XO5J0DMr16VOFazIJfXyj
 MQ4a4949VhH1yGPAZedNj02uzWD6V91fGzmK+qUuYoL65oEH5nWX9nbIU34hGXz6LPLG1BiVndD
 RAmH53wCKCfmJD4GZrrjLqwtyS3tRmfd+HH/UHTJAuftkzziEcgumdjMEIPVNtVBlbcw6dnr9S1
 N8vPl4bSO2SIxcU+h4PjQUKIMb5RgCEin9CcdyJmLYNefL2+VRp0jWziAu0eJyT7nlUBlZCJvGi
 oQiAhGqdr4gO4BQ==
X-Developer-Key: i=airlied@redhat.com; a=openpgp;
 fpr=10A6D91DA1B05BD29F6DEBAC0C74F35979C486BE
X-Endpoint-Received: by B4 Relay for airlied@redhat.com/default with
 auth_id=1321
X-Original-From: Dave Airlie <airlied@redhat.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: airlied@redhat.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dave Airlie <airlied@redhat.com>

nova-core currently binds to every NVIDIA GPU it supports
(GSP-capable, Turing and later GPUs), competing with nouveau for the
same devices.

Add the NOVA_CORE_BIND_GSP Kconfig option (default n) and a bind_gsp
module parameter, defaulting to the Kconfig value and able to override
it in both directions. Unless one of them requests binding, probe()
rejects the GPU with -ENODEV and leaves the device to other drivers,
such as nouveau. The PCI driver still registers, so module autoloading
via modalias keeps working when binding is disabled.

The option is also the single switch deciding which driver claims
GSP-capable GPUs by default: nouveau's bind_gsp parameter (previous
patch) defaults to its inverse, so saying Y here makes nova-core the
default driver for GSP-capable GPUs without any additional nouveau
configuration. Configurations that do not build nova-core at all are
unaffected.

As nova-core is work in progress, the default is to not bind at all.
Developers can enable binding with CONFIG_NOVA_CORE_BIND_GSP=y, or
nova-core.bind_gsp=1 on the kernel command line.

Signed-off-by: Dave Airlie <airlied@redhat.com>
---
 drivers/gpu/nova-core/Kconfig      | 21 +++++++++++++++++++++
 drivers/gpu/nova-core/driver.rs    |  4 ++++
 drivers/gpu/nova-core/nova_core.rs | 24 ++++++++++++++++++++++++
 3 files changed, 49 insertions(+)

diff --git a/drivers/gpu/nova-core/Kconfig b/drivers/gpu/nova-core/Kconfig
index 2e11e46c99c7..a6d8797d245c 100644
--- a/drivers/gpu/nova-core/Kconfig
+++ b/drivers/gpu/nova-core/Kconfig
@@ -30,3 +30,24 @@ config NOVA_CORE_SELFTESTS
 	  logs its failure and lets the probe continue.
 
 	  If unsure, say N.
+
+config NOVA_CORE_BIND_GSP
+	bool "Make nova-core the default driver for GSP-capable GPUs"
+	depends on NOVA_CORE
+	default n
+	help
+	  Make nova-core bind to all NVIDIA GPUs it supports by default,
+	  and have nouveau leave GSP-capable (Turing and later) GPUs to
+	  nova-core instead of claiming them itself. Pre-Turing GPUs are
+	  always left to nouveau.
+
+	  By default nova-core does not bind to any GPU and leaves NVIDIA
+	  GPUs to other drivers, such as nouveau. Say Y here, or boot with
+	  nova-core.bind_gsp=1, to make nova-core claim GSP-capable GPUs
+	  instead. For a single boot, nouveau.bind_gsp=1 makes nouveau
+	  claim them again.
+
+	  nova-core is work in progress and may not be functional, so this
+	  is intended for nova developers and testers only.
+
+	  If unsure, say N.
diff --git a/drivers/gpu/nova-core/driver.rs b/drivers/gpu/nova-core/driver.rs
index bea1b1b0844c..89f53944597c 100644
--- a/drivers/gpu/nova-core/driver.rs
+++ b/drivers/gpu/nova-core/driver.rs
@@ -106,6 +106,10 @@ fn probe<'bound>(
         dev_dbg!(pdev, "Probe Nova Core GPU driver.\n");
 
         try_pin_init!(NovaCore {
+            _: {
+                crate::NovaCoreModule::check_bind_allowed(pdev)?;
+            },
+
             _: {
                 pdev.enable_device_mem()?;
                 pdev.set_master();
diff --git a/drivers/gpu/nova-core/nova_core.rs b/drivers/gpu/nova-core/nova_core.rs
index 84f777844592..0aaf4f6c07f8 100644
--- a/drivers/gpu/nova-core/nova_core.rs
+++ b/drivers/gpu/nova-core/nova_core.rs
@@ -4,6 +4,7 @@
 
 use kernel::{
     device,
+    device::Core,
     driver::Registration,
     pci,
     prelude::*,
@@ -68,6 +69,25 @@ pub(crate) fn debugfs_data<'a>(_dev: &'a device::Device<device::Bound>) -> &'a D
     }
 }
 
+impl NovaCoreModule {
+    /// Check whether nova-core is allowed to bind to GPUs.
+    ///
+    /// Binding needs to be requested explicitly, either through the
+    /// NOVA_CORE_BIND_GSP Kconfig option or the `bind_gsp` module parameter.
+    /// Otherwise, NVIDIA GPUs are left to other drivers, such as nouveau.
+    pub(crate) fn check_bind_allowed(pdev: &pci::Device<Core<'_>>) -> Result {
+        if crate::module_parameters::bind_gsp.value() {
+            return Ok(());
+        }
+
+        dev_info!(
+            pdev,
+            "Not binding to GPU; enable with CONFIG_NOVA_CORE_BIND_GSP=y or nova-core.bind_gsp=1\n"
+        );
+        Err(ENODEV)
+    }
+}
+
 impl InPlaceModule for NovaCoreModule {
     fn init(module: &'static kernel::ThisModule) -> impl PinInit<Self, Error> {
         try_pin_init!(Self {
@@ -97,6 +117,10 @@ fn init(module: &'static kernel::ThisModule) -> impl PinInit<Self, Error> {
             default: false,
             description: "Keep the GSP-RM log buffers in debugfs after their GPU is unbound",
         },
+        bind_gsp: bool {
+            default: cfg!(CONFIG_NOVA_CORE_BIND_GSP),
+            description: "Bind to GSP-capable GPUs, making nova-core the default NVIDIA driver",
+        },
     },
 }
 

-- 
2.56.1



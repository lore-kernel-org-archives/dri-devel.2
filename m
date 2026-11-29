Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 113A7606A693
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 11:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bPx7NXoS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C40F10E6F9;
	Sun, 29 Nov 2026 11:37:45 +0000 (UTC)
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com
 [209.85.221.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2225F10E683
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 11:37:32 +0000 (UTC)
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-4ac109a8a12so5611199f8f.3
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 03:37:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952250;
 x=1796557050; darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Qea1v0Vp8hLC0WNJOyR/kczlx5f60fRohRROOhdGfLg=;
 b=bPx7NXoSh1bdXo9FNslmyK8ajXig1vjbdNzYvupofdzvy8DLVMIhDFcdyRK/nIAg3I
 QUV7rU2YWoTZyb4w+sArUqHO/F1mB6Lj/ZkZLzzJ9Jj01/MU8CAtQUH9RjKxGwfHYPch
 B8UYacMlpHE56INIpHgF+bAjpQuGAANCDUWet8w6E9BgrGr5p99Zc7JF4Bpb0prclnfd
 JBD3DM2ZcPDbSyKiNeLbIlY/LlWN0AX3A8O2N2zdFQbAa43f+4oTWf2tDc4/+x3yFsVQ
 DjtuGe7zZA/KS7zB90SxQjxIvdTzFo6Kwj5QAlcLvYWszhuw28G+CNqLgzOICd3aPcFC
 2N6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795952250; x=1796557050;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Qea1v0Vp8hLC0WNJOyR/kczlx5f60fRohRROOhdGfLg=;
 b=fAfZPhfnC3yPiVWZaFGNn7BdmQEgJUEgMd/jjbBv0nYMyOEFU6p1bMHoroKVKEKDLB
 Ow86CbQm+f/P8dL2R++/5/leg8g0iSYJ8ryWvNLSB00psJZUM61LtdGE7Zohfo54rmNc
 KBDaHRPMIo0BqIc9Z7bFU0A+k52DOQBoAOFylAXBo79kKUxeWOXMk6UIpD+HcBI9eueL
 3VqspZnOGNx0TLQC4hY3PvPzdS5T2c4Gqgk/llVVFLpJnLbZKOSx7y9BR360h6ldu1tt
 DRLd21hzmrWiguRqPQfnP/Q/JcoojGlUYyT1ecm3N6TxECpRDwXSOLVeS9QVngXPpiB3
 AwWw==
X-Forwarded-Encrypted: i=1;
 AL+hErEGN1WlIcXvqe6A4X3wzdsdmJYfRy+440YBuIPbJRAWJhWIYdpp1jRY7Lo77oVYcvLS2sa87HnsNTo=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/4Q4pmiWTIZ27IHBHgMvruOrdCU6/lebTwZrawnh7xffbu5B0M
 2r19vPmjwyIMIgp5hZzD6oasaK+tJCowv2rKOX6YbO6I2iVliWyKAhwToDRdWDPzBQQ=
X-Gm-Gg: AZFdTZf6vVtEIRVYHPsIq2uoYPO5Xe3cHbukDKmTj6QSEsDKozyyirsFluFFlb020gv
 BEoscjxRiMd9DMEtvnzsjnpU2g1e69hCbM+/cvQnWfGpn47dQs9eYr1SkelMOzsGhXwO5D1iJh7
 WkE2+VYWP3dEuCO4c1e57f1nNmgorxpOvgaXgTHa7Tj0EtdcUy5o4MAd/n8Tg6sdUof/+olFe9v
 TTqwoYk/z0oCOiq6t/vx0llMJWckdIxauWmh94GInxsqbAlomxCC5Tl5EhQylNU4WfwqHVTB4DG
 25vj9qBscFcgWIROfOiL57jdO6xsEBAHnbDOz+DZwYn9ma9gk327Ml7q792wrdg0LzS4sLh3/6M
 iF33mW1xbkkY8oPQ9coyhS/6pdpDSKIpG9RN/LQmnEb6fyrC1ayOnxNNl2SFtod7NUz9ReGAl3R
 6w5dQrIVDg/2NgJO3krFbd6J8HLByk2rrR/s4xpNuyi8vCr5m0aDpQLPeAwUxmC7ZM/goLYimYd
 6oW3jymoRMnqNEgVXxfPzo58Er9x7GsJgp1raJdlFj35LdIyg6EIu/n/BG9Dy43V/UhrpRpGyb4
 sROX9O3VFcijCsYKD2UlrLylUTMHhzSnfrwKJm6EWELAJ04WkOfc9iJdQHph4osjhPZeC/l8YZm
 nTuu8cZU2eEIgIMuOFuBA1geX9nnzJ1VPLlKroSZEYIsyOkWl4YTnhryH6LgfCgopvfdsyTc=
X-Received: by 2002:a05:6000:3113:b0:4c0:a100:dc7f with SMTP id
 ffacd0b85a97d-4c0a100dca2mr13519288f8f.43.1795952250386; 
 Sun, 29 Nov 2026 03:37:30 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz.
 [46.135.55.250]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.37.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 03:37:29 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 12:35:45 +0100
Subject: [PATCH v4 12/14] Documentation: accel/thames: Add initial docs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-thames-v4-12-003b1e3365bf@tomeuvizoso.net>
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
In-Reply-To: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
To: Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
 Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, 
 Andrei Aldea <a-aldea@ti.com>, Chirag Shilwant <c-shilwant@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Oded Gabbay <ogabbay@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 Markus Elfring <Markus.Elfring@web.de>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, 
 Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Philipp Stanner <phasta@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-doc@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With pointers to the other components, how users can make use of it, and
how to enlarge the CMA pool when a model's buffers exceed it.

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>

---

v4:
- Describe the attach, the capability query's contents and the CMA pool.
- Call the firmware's word the sequence number, as the uAPI's Fence is
  the dma-fence.
---
 Documentation/accel/index.rst        |  1 +
 Documentation/accel/thames/index.rst | 54 ++++++++++++++++++++++++++++++++++++
 MAINTAINERS                          |  1 +
 3 files changed, 56 insertions(+)

diff --git a/Documentation/accel/index.rst b/Documentation/accel/index.rst
index cbc7d4c3876a..eb115413db07 100644
--- a/Documentation/accel/index.rst
+++ b/Documentation/accel/index.rst
@@ -11,3 +11,4 @@ Compute Accelerators
    amdxdna/index
    qaic/index
    rocket/index
+   thames/index
diff --git a/Documentation/accel/thames/index.rst b/Documentation/accel/thames/index.rst
new file mode 100644
index 000000000000..7d3c4727b5bc
--- /dev/null
+++ b/Documentation/accel/thames/index.rst
@@ -0,0 +1,54 @@
+.. SPDX-License-Identifier: GPL-2.0-only
+
+============================================================
+ accel/thames Driver for the C7x DSPs from Texas Instruments
+============================================================
+
+The accel/thames driver supports the C7x DSP cores of the Texas Instruments
+J722S as compute accelerators, for workloads such as machine learning
+inference.
+
+Each core runs a firmware that remoteproc (Documentation/staging/remoteproc.rst)
+loads; the driver attaches to a core when remoteproc starts it, or at once if it
+is running, and resets a core through it after a fault or a timeout.  The
+firmware's source is at https://gitlab.freedesktop.org/tomeu/thames-firmware/.
+
+The driver and the firmware of a core share a block of memory reserved in the
+device tree.  It holds the core's Ring, the queue of submitted Jobs in the order
+the core runs them, and the sequence number the firmware writes as each Job
+completes.  The driver adds an entry to the Ring and rings a mailbox doorbell;
+the firmware rings one back when the sequence number moves.
+
+Each file that opens the device gets a Context: a page table the core switches
+to while it runs the Context's Jobs, so the buffers of one client are isolated
+from the others'.  A buffer is created without a mapping and bound into the
+Context at a DSP address the client chooses.
+
+A Job is created once from a program, its parameters and the transfers the
+core's DMA unit performs around it, and is checked then.  It can then be
+submitted any number of times, in arrays of Jobs that run in order and signal
+sync objects when they finish; the call waits on no sync object, the fences of
+the listed buffers order the work.  The drm-gpu-scheduler spreads the
+submissions over the cores.  A Job that faults leaves a fault record, which
+userspace reads with a query; the capability query returns the kernel driver's
+own limits and address ranges, and the hardware ID on which userspace keys the
+hardware's sizes and addresses.
+
+The buffers a Job's transfers read or write are created contiguous, from the
+kernel's default CMA pool.  A model's largest buffer can exceed the pool's
+default size (32 MiB in the arm64 defconfig); the driver then logs an error
+with the size asked for, and the pool is enlarged with the ``cma=`` kernel
+parameter or ``CONFIG_CMA_SIZE_MBYTES``
+(Documentation/admin-guide/kernel-parameters.txt).
+
+Everything else is done in userspace, as a Gallium driver (also called thames)
+that is part of the Mesa3D project: https://docs.mesa3d.org/teflon.html
+
+The interface is described in ``include/uapi/drm/thames_accel.h``.
+
+.. kernel-doc:: include/uapi/drm/thames_accel.h
+   :doc: Terms
+
+Hardware currently supported:
+
+* J722S
diff --git a/MAINTAINERS b/MAINTAINERS
index 065723fa307c..9ef30eaf381b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -8224,6 +8224,7 @@ M:	Tomeu Vizoso <tomeu@tomeuvizoso.net>
 L:	dri-devel@lists.freedesktop.org
 S:	Supported
 T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
+F:	Documentation/accel/thames/
 F:	drivers/accel/thames/
 F:	include/uapi/drm/thames_accel.h
 

-- 
2.54.0


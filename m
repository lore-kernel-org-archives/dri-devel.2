Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF873606A699
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 11:37:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ioKyb8bB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E835710E224;
	Sun, 29 Nov 2026 11:37:03 +0000 (UTC)
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com
 [209.85.221.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 72B3310E224
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 11:36:58 +0000 (UTC)
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4a2f4ca0dcfso5425955f8f.1
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 03:36:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952217;
 x=1796557017; darn=lists.freedesktop.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Up52CMH6/hGgI+D6aYI89f0C8Pa2k+oiKGw23/udMKg=;
 b=ioKyb8bB2EPQhIz/s2fVTBgeDI6BRPN45Q6JC08UvRKDy40VNndads4CYk9j+iNjxE
 N3G/F7RSczr9qjWsSBaq5N3LX9Q/NfXua7tkFLbvP4HyTOnFW1RCRByQgkRca7JN9pml
 AbUzKzygDJ9eCHKIf8fuJPVB5PYOn37Xj7IyRomU16mUA8MGYeK467mKq9tOhGfUXZkk
 FolshpO9xfYmBhluaZwaDpGafCyo2yeNGGQhRUJ/jsPcyoa/0UvI0HJ60YdtgH+jIGCn
 RCIBoHNqP5/VBIwFIS/P9cTv70UGSFMB+eMRLBxJFUaiIMjO50vVgckPJOWb1cDxXUwl
 l2sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795952217; x=1796557017;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Up52CMH6/hGgI+D6aYI89f0C8Pa2k+oiKGw23/udMKg=;
 b=n0RvzLOHKQZDQJOs1TQwPUdhCLPWN4+PP2lBGRLv3889/nHCg9gCQUI2iAGMRKdKOc
 0rKyY/ysffCxvDiBrLKd2Gs5wcTIaKHM7IUuMaQQv3KrCPTcGyNM5QxBr4C/V6A/wzs1
 9BZWutxAaIuu3jQ3/UJMO1X55e7kiEBSyiyGzduPiT30dDE5gY/NwtvDeZiFO9n2ZM9Q
 bVmNVj2Z2sz6D775/imyVoy28sHVCPGuah72DPQzXTbe42/mtWig769eq+H6iAKWXX6b
 ocoeMPBwctZmRxiw0KF4R+tvQ3snQ0/6gF2BteAdqgsZ/L++etrBSvagocieGn51Phm3
 9Q/g==
X-Forwarded-Encrypted: i=1;
 AL+hErEccEYCM54mCfULLLDF6b7iLoU72FM3RQWIUjrIifQmfx6OKFAGV8qbzGXUpZvS5vq7VY6RSjToc2g=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9rpHlYHrIpwM1w36d7hRicIYg1YccuNCd3PyZdZmxmxfpxPztq
 vb36umx9+8UlUH4E+jVO2uzwsefAivLXul8HZHoXxA8xVGT3HSFr+yrx1c05t+/zb+A=
X-Gm-Gg: AZFdTZcKEVF3RktH3yMJE7VL+/czl6NmemZ5vV6YTjwQiofhGlHWceefLiwVmUoD1VD
 XwwhU2WMM/EKXSp9C2Se7itsTmpk0G/Mo/6FazIxqs9rgQHOZSA8KMK39XZlDV1pdbXQ0jvGx+p
 C0C09aE7xDNFzevXeWLDjruE2fMYNwaOTtoH4+awRORwKrUkn0TuGHEyfZpcvRVSoscqntz1sm9
 Dm2ZrfpmLQseepzwEEfk7GSR0qIRnRM+0DDybRzBGBedIloONgtjXqRsKfrosmuRa8q6jIqBhwQ
 Sw/rzArcN8EQx+pisLS6JmpdovCitWOenj1fPlF2ujaJmdMPc9JTMaEzRH3oLXbJsRHrd/ergCv
 3MjwaMXSVDhp6SjdeCElyAq+1YyrGtshg0ED1tM/vJZp/JlcbNmv5PwHqT5dwSNgUzpegw54UR5
 +xm40ZUsBOA4SqjqmdujXBOB1WAHU9NQdVkwCr/JJWLS9cLlVd70u2hRel2M13PBYwbKAWiC3J9
 x6/IETsdYj7byfJnf7AV+5M8EmobkVZabIoKJUgOj2V1dzMInGyJc1Xw5Jrc2Cq2ziS9feUlrx5
 /T0DWItNUZV3IwCg4zZ6iBS5tpaD15kl1zdSErIloV5xy7tEcOm9whrV67pkNCNp733dc7Atl4x
 ZcZ0l2atoMiSLGGyzR6ZrYh3GHg1tDnrXACXs175eHf3afOk9/g==
X-Received: by 2002:a05:600c:1d8c:b0:4bb:5345:606b with SMTP id
 5b1f17b1804b1-4bb8882358dmr599751225e9.31.1795952216666; 
 Sun, 29 Nov 2026 03:36:56 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz.
 [46.135.55.250]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.36.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 03:36:56 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Subject: [PATCH v4 00/14] New DRM accel driver for Texas Instruments' C7x DSPs
Date: Sun, 29 Nov 2026 12:35:33 +0100
Message-Id: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAUODGsC/22NwQ6CMAxAf4Xs7My6ji3z5H8YDxOq7AAzDBeV8
 O8ODmiCx9f2vY4sUu8pskMxsp6Sjz50GdSuYFXjuhtxX2dmUkgtAJAPjWspckQF0jhZW6hZPr7
 3dPXPJXQ6Z258HEL/WroJ5ukmkYALbi1akRcWTXUcQkuP5N8hhn1HA5tDSf7KapVllskqpzVqE
 qX4L+Mqg5Dfz5hldBclnAMDpdnK0zR9AOcIP8QcAQAA
X-Change-ID: 20260113-thames-334127a2d91d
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

This series adds a new DRM accel driver that supports the C7x DSPs
inside some Texas Instruments SoCs such as the J722S (the only SoC
currently supported). These can be used as accelerators for various
workloads, including machine learning inference.

This driver attaches to the DSPs through remoteproc and talks to the
firmware running on them through shared memory and a mailbox. The
firmware is the accelerator's command processor: the driver pushes Jobs
onto a per-core Ring in shared memory and rings a mailbox doorbell; the
firmware runs each Job's Kernel in the DSP's user mode on the client's
own page table, writes the Job's sequence number when the Job is done
and rings back.

The kernel driver itself allocates buffers, manages contexts and submits
jobs to the DSP firmware. It also populates the per-client page tables
with io-pgtable-arm.

No carveout holds buffers any more: every buffer is the kernel driver's
and mapped through the DSP's MMU in the client's own page table, which
answers Andrew F. Davis's question on v2. The one reserved region the
driver uses is the first 256 KiB of the IPC pool, where the handshake,
the Ring, the Context table and the Jobs' transfer tables live. A buffer
that a DMA transfer names must be physically contiguous, since the DRU
does not go through the MMU; the client asks for that at creation. Such
a buffer is coherent memory the CPU maps write-combined, as Ethos-U and
vc4 do, from the default CMA pool, which a model's largest buffer can
exceed.

If there is more than one C7x DSP core, the driver will load balance
jobs between them with drm-gpu-scheduler.

The firmware isolates clients by using its MMU to protect their memory
and by running their kernels at a lower privilege level.

Besides executing user-generated DSP kernels, the firmware can also
execute DMA transfers at the request of userspace. These don't go via
the MMU, so are validated by the kernel driver.

The source code for the firmware running on the DSP is available at:
https://gitlab.freedesktop.org/tomeu/thames-firmware/ mostly under the MIT
license. The ABI with the firmware is defined in a shared header with
versioning. This series was tested with the firmware at its tag
thames-v4.

Known limitations of this version:

- Runtime power management is not implemented (system suspend and
  resume are).
- The J722S does not resume from s2idle with TI's shipped
  system-controller firmware, on the EVM or on the BeagleY-AI, with or
  without this driver loaded. The driver's suspend and resume callbacks
  ran on the BeagleY-AI as the freeze and thaw of a hibernation attempt,
  also with Jobs in flight, but never across a real suspend.
- The submit IOCTL waits on no sync object, which a Vulkan driver will
  need.
- The 4D block move is the only DMA transfer type accepted.
- One firmware image serves both cores; a core found running another
  firmware stays offline after the handshake's five seconds, until
  remoteproc stops and starts it.
- The DRU channel stride is stated for the J722S instead of queried.
- The J722S is the only SoC this version runs on.

Two additions were needed in the device tree bindings:

- a second mailbox doorbell, since remoteproc's own serves rpmsg and
  this firmware rings the Ring's; and
- reg entries for the AUX SRAM and the DMA engine's registers, which
  the driver maps into every client's page table.

Everything else is done in userspace, as a Gallium driver (also called
thames) that is part of the Mesa3D project: https://docs.mesa3d.org/teflon.html

Userspace portion of the driver: https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/39298

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
---
Changes in v4:
- The firmware requests its own timer from the system controller; the
  timers' power domains are gone from the bindings, the device tree and
  the driver
- A core is attached whenever remoteproc starts it; the probe no longer
  boots cores or defers while remoteproc's auto-boot is pending
- The platform device is created only with an available C7x node
- The capability query carries the kernel driver's own limits and the
  hardware ID
- Contiguous buffers come from the GEM DMA helper, coherent and
  write-combined
- Client buffers are no longer 2 MiB aligned and are mapped in 4 KiB
  pages only (Christian König)
- A buffer unbound while Jobs of its Context may run is kept until they
  end
- A transfer's destination is bounded by the counts the DRU walks
- After a reset the firmware empties the Ring; the kernel no longer
  moves its head
- The uAPI comments state each errno
- The driver depends on 4 KiB host pages
- List the two sub-mailboxes as items (Krzysztof Kozlowski)
- Smaller changes are listed in each patch
- Link to v3: https://patch.msgid.link/20261023-thames-v3-0-3ab40aa17157@tomeuvizoso.net

Changes in v3:
- Shared-memory ring and mailbox doorbell replace rpmsg
- The kernel driver writes the client page tables
- Buffers are bound at userspace-chosen DSP addresses
- Kernels run in the DSP's user mode; faults reported per job
- DRU transfers submitted by userspace, checked and translated by the kernel driver
- System suspend and resume
- Versioned firmware ABI; hardware ID reported and checked against the SoC
- Firmware rewritten bare-metal, MIT
- Link to v2: https://lore.kernel.org/r/20260114-thames-v2-0-e94a6636e050@tomeuvizoso.net

Changes in v2:
- Add thames_accel.h UAPI header (Robert Nelson).
- Link to v1: https://lore.kernel.org/r/20260113-thames-v1-0-99390026937c@tomeuvizoso.net

To: Bjorn Andersson <andersson@kernel.org>
To: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Suman Anna <s-anna@ti.com>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>
To: Oded Gabbay <ogabbay@kernel.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Kees Cook <kees@kernel.org>
To: "Gustavo A. R. Silva" <gustavoars@kernel.org>
To: Sumit Semwal <sumit.semwal@linaro.org>
To: Christian König <christian.koenig@amd.com>
To: Jonathan Corbet <corbet@lwn.net>
To: Shuah Khan <skhan@linuxfoundation.org>
To: Randy Dunlap <rdunlap@infradead.org>
To: Nishanth Menon <nm@ti.com>
To: Vignesh Raghavendra <vigneshr@ti.com>
To: Tero Kristo <kristo@kernel.org>
To: Philipp Stanner <phasta@kernel.org>
Cc: linux-remoteproc@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
Cc: linux-hardening@vger.kernel.org
Cc: linux-media@vger.kernel.org
Cc: linaro-mm-sig@lists.linaro.org
Cc: linux-doc@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org

---
Tomeu Vizoso (14):
      dt-bindings: remoteproc: k3-dsp: Add the L2 auxiliary and DRU regions
      dt-bindings: remoteproc: k3-dsp: Allow a second sub-mailbox
      accel/thames: Add header with IPC definitions
      accel/thames: Add driver for the C7x DSPs in TI SoCs
      accel/thames: Create a context per client on device open
      accel/thames: Add IOCTLs for BO creation and mapping
      accel/thames: Add support for submitting DMA operations
      accel/thames: Add IOCTLs for job creation and submission
      accel/thames: Recover from faults and timeouts
      accel/thames: Add IOCTL for memory synchronization
      accel/thames: Install memory mappings populated and dirty
      Documentation: accel/thames: Add initial docs
      arm64: dts: ti: k3-j722s: Add the AUX L2 SRAM and DRU regions
      arm64: dts: ti: k3-j722s: Add second submailbox to the C7x cores

 Documentation/accel/index.rst                      |    1 +
 Documentation/accel/thames/index.rst               |   54 +
 .../bindings/remoteproc/ti,k3-dsp-rproc.yaml       |   18 +-
 MAINTAINERS                                        |    9 +
 arch/arm64/boot/dts/ti/k3-j722s-main.dtsi          |   16 +-
 .../boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi      |   16 +-
 arch/arm64/boot/dts/ti/k3-j722s.dtsi               |    4 +
 drivers/accel/Kconfig                              |    1 +
 drivers/accel/Makefile                             |    3 +-
 drivers/accel/thames/Kconfig                       |   32 +
 drivers/accel/thames/Makefile                      |   12 +
 drivers/accel/thames/thames_abi.h                  |  242 ++++
 drivers/accel/thames/thames_core.c                 |  808 ++++++++++++
 drivers/accel/thames/thames_core.h                 |  120 ++
 drivers/accel/thames/thames_device.h               |  112 ++
 drivers/accel/thames/thames_drv.c                  |  588 +++++++++
 drivers/accel/thames/thames_drv.h                  |   83 ++
 drivers/accel/thames/thames_gem.c                  | 1080 ++++++++++++++++
 drivers/accel/thames/thames_gem.h                  |   74 ++
 drivers/accel/thames/thames_job.c                  | 1333 ++++++++++++++++++++
 drivers/accel/thames/thames_job.h                  |   86 ++
 drivers/accel/thames/thames_trace.h                |   77 ++
 drivers/accel/thames/thames_transfers.c            |  401 ++++++
 drivers/accel/thames/thames_transfers.h            |   52 +
 include/uapi/drm/thames_accel.h                    |  820 ++++++++++++
 25 files changed, 6031 insertions(+), 11 deletions(-)
---
base-commit: 5ce32a0c94a827ff44ee60898c28060714dcff75
change-id: 20260113-thames-334127a2d91d

Best regards,
--  
Tomeu Vizoso <tomeu@tomeuvizoso.net>


Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9DC8606A337
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:31:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HOm5sHgY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 092AB10FFF6;
	Wed,  2 Dec 2026 09:30:45 +0000 (UTC)
Received: from mail-ua1-f51.google.com (mail-ua1-f51.google.com
 [209.85.222.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D90E110E47F
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 01:54:06 +0000 (UTC)
Received: by mail-ua1-f51.google.com with SMTP id
 a1e0cc1a2514c-99e81f5ec91so6115967241.2
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 17:54:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796176446; x=1796781246; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=T/m9/M3n8HP3hg24br8PGbCRw2JEKIeLIhLnUJsPhVI=;
 b=HOm5sHgY3sBKlxyMucAWimDEV7GHTSOqVXYatZelFJ9NBCgeVP7mGDUTetvPx64uBc
 2DU+J+MRMRx/Jo2zuvvG6EQNWL43EBIY+Go5uLONnduaJjh+crQWKB2jhyeFUXEMl5y5
 JzyEXTk/pDXZq1gXn9Zx27IPak1vA14qajhTtEDOcRBDW4p1Edvy4zT92uOIgNcHhgc4
 hp0F/eUp3SdO38XFmwJbitTr+exUvjr6MsAGWMBPeFhjdwwrlF2xHAT4zJkt9W/uMNRG
 fv+d46N6l8VTkQU33+K6BWkzy3XSmDogMPpvp8gvUGgZxlC7/vZ5Mw/SMjOQMPlbQs74
 7V7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796176446; x=1796781246;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=T/m9/M3n8HP3hg24br8PGbCRw2JEKIeLIhLnUJsPhVI=;
 b=sp/+fxlrjwhYx9Wsv7e72mEI8ucffqnjnxyTjLlzw1xaUoTVUg+LH6LcRob+JtRkRy
 hyW4CSw4KdlEZD1/+FCtg9SeGlNcYZOgRJFoaQcKQALjkuubTMl4Otp4TzKHLda0GA1r
 Tlku6zPiVtSLU8zMJcHkEqSogTl7w5MwwvYfdvOT4LMzR0EPYJe2+LzMUr3P5nhD4+RK
 7rd6UN7aCvt9TY3vHtpSXVlw6+jO+5ttk1N6kqXwTYJOfzKLG1eeAhBnJd1+ktFlUwiC
 gAalFhC4kicxqTCpys5Y7fTpd5CnqCV+eceLUtErTKYUEFPC1ho4sxu3UDwW4eGs4VxP
 90hg==
X-Forwarded-Encrypted: i=1;
 AL+hErElJLvMHjP0yA0JJEkimZ8MHmp34X+v7klttOeRs9rp64eYdqiEGnfCv832/EV6KSm1bapBAn6J5dU=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8BAGZhTeRNu9/omuHCNVDwPL0RAvwn78y+KMc1msLo2n+iTJZm
 TbMvAOXsgcIcedmpKaKOIP1ELbOqpRiu+3mdLK1aQrY9XYAQ30RRHAu7
X-Gm-Gg: AZFdTZdyEsfIqS/Djg1xYON8nFmZTvtahQvBZH5U+hqnnT1Vauav6ZEpBTrRyZXWZnB
 pXCvp0SvlklQEUapHp8QD+/QBq7gvcPkhUR3rqWBfhJqvK4EbzyAdODF3hmLRm8i635KhEvhuq2
 LCDceam7jHQXNiVp98DPs62+hAqDhQENzpf41DewHhQSD8ggzZ3AVrtsIjHyvS9vmhoWeUUauFj
 zGKQ36tvt83VAnuOTb2MzktUbbctWZdlFdz5n2yHENr0YYQfvvi0KcGSG9wlTT76/JkSC3uRPKd
 Y82dqAu0MMi/kkzlGdIRouHcTlHkvyA2TpxCLF6GiSv5MCIQRzX7yKrFvW3IdvsBec3hNpwEAEt
 IDU2pLZWYiue4+p0dz18MERv1aWJ8glrNCNTpKOw4a6wNdxc+y5KIiFWPXH2uRsDhNFIx4JunVW
 68GVaU9au40/fYHyGQKprFK0mrlMGJni27sDBHhod9v+zdGQ5PFJlxy49nu9gAJ7El/3mdHy1Yc
 G/5FGoSjfaf3dmWiPglJMMLG16W2v+rVrUkwLALHc+foFDXyH+806UcDwZAkCVIoXVVZhezesBU
 70eAPVbIh2s4yM3qGoWpEvTaTXdFwIlhNVCY0X+x3mS4OIWXLmb2UH6/JyJjB5D4tlvcgraY6At
 HIS+dpOqN25MNr9glpJ7BsbzPyel/Hpu4hqJZ0yOu7g==
X-Received: by 2002:a05:6102:442a:b0:7d2:b199:670f with SMTP id
 ada2fe7eead31-7d7393cefd1mr24559761137.17.1796176445444; 
 Tue, 01 Dec 2026 17:54:05 -0800 (PST)
Received: from fedora.tail32f8bf.ts.net (201-189-218-205.fo.baf.movistar.cl.
 [201.189.218.205]) by smtp.gmail.com with ESMTPSA id
 a1e0cc1a2514c-99ef5ab0a98sm5293467241.0.2026.12.01.17.54.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 17:54:05 -0800 (PST)
From: =?UTF-8?q?Agust=C3=ADn=20Pereira?= <agustin.pereira.ro@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>, Alice Ryhl <aliceryhl@google.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org,
 =?UTF-8?q?Agust=C3=ADn=20Pereira?= <agustin.pereira.ro@gmail.com>
Subject: [RFC PATCH] gpu: nova-core: gsp: add RM alloc/control/free RPCs and
 client/device API
Date: Tue,  1 Dec 2026 20:53:57 -0500
Message-ID: <20261202015357.153058-1-agustin.pereira.ro@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 02 Dec 2026 09:30:25 +0000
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Nova-core currently supports only fixed boot and teardown GSP RPCs
(`SetSystemInfo`, `SetRegistry`, `GetGspStaticInfo`, and
`UnloadingGuestDriver`). Higher-level GPU subsystems such as FIFO, GR,
and CE engines require allocating, controlling, and freeing GSP-RM
objects arranged in a client -> device -> subdevice hierarchy.

Implement the GSP-RM object RPC layer and RAII handle abstractions:

- Add the r570.144 firmware definitions (`rpc_gsp_rm_alloc_v03_00`,
  `rpc_gsp_rm_control_v03_00`, `rpc_free_v03_00`,
  `NV0000_ALLOC_PARAMETERS`, `NV0080_ALLOC_PARAMETERS`, and
  `NV2080_ALLOC_PARAMETERS`) and wrap them in firmware-independent
  types in `gsp::fw::commands` with compile-time layout assertions and
  `RmStatus` (`NV_STATUS` to kernel `Error`) conversion.
- Expose `MsgFunction::GspRmAlloc` and implement typed `CommandToGsp` /
  `MessageFromGsp` commands (`RmAlloc`, `RmControl`, and `RmFree`) in
  `gsp::commands`, draining echoed reply payload bytes so the command
  queue does not warn on unprocessed data.
- Add `gsp::rm` providing `RmHandle`, an `IdPool`-backed
  `RmClientIdAllocator` for handle allocation and recycling, and RAII
  handles (`RmClient`, `RmDevice`, `RmSubdevice`, and `RmObject`) whose
  Rust lifetime hierarchy enforces child-before-parent `FREE` teardown.
- Wire `Gsp::alloc_client()` into a `CONFIG_NOVA_CORE_SELFTESTS` probe
  self-test and add KUnit unit tests (`nova_core_gsp_rm`) covering
  handle encoding, allocator growth/recycling, `RmStatus` mapping, and
  RPC wire serialization/reply decoding.

Testing:
- Compiled `drivers/gpu/nova-core.o` and `drivers/gpu/nova-drm.o` with
  `LLVM=1 W=1 CLIPPY=1` (`CONFIG_RUST=y`, `CONFIG_NOVA_CORE=m`,
  `CONFIG_DRM_NOVA=m`) under both (`CONFIG_NOVA_CORE_SELFTESTS=y`,
  `CONFIG_KUNIT=y`) and (`CONFIG_NOVA_CORE_SELFTESTS=n`,
  `CONFIG_KUNIT=n`) with zero warnings.
- Verified formatting with `rustfmt --check` and patch style with
  `scripts/checkpatch.pl`.
- Not tested on NVIDIA GPU hardware (live GSP `GSP_RM_ALLOC` / `FREE`
  self-test execution remains to be verified on hardware); KUnit tests
  were compile-tested only.

This change was drafted with the assistance of an AI coding assistant
and must be reviewed and signed off by the human submitter.

Signed-off-by: Agustín Pereira <agustin.pereira.ro@gmail.com>
---
 drivers/gpu/nova-core/gpu.rs                  |   4 +
 drivers/gpu/nova-core/gsp.rs                  |  17 +-
 drivers/gpu/nova-core/gsp/commands.rs         | 183 +++++
 drivers/gpu/nova-core/gsp/fw.rs               |   2 +
 drivers/gpu/nova-core/gsp/fw/commands.rs      | 230 +++++++
 .../gpu/nova-core/gsp/fw/r570_144/bindings.rs |  73 ++
 drivers/gpu/nova-core/gsp/rm.rs               | 639 ++++++++++++++++++
 drivers/gpu/nova-core/sbuffer.rs              |   1 -
 8 files changed, 1147 insertions(+), 2 deletions(-)
 create mode 100644 drivers/gpu/nova-core/gsp/rm.rs

diff --git a/drivers/gpu/nova-core/gpu.rs b/drivers/gpu/nova-core/gpu.rs
index 4e59072cab50..10a3d2ae4d6f 100644
--- a/drivers/gpu/nova-core/gpu.rs
+++ b/drivers/gpu/nova-core/gpu.rs
@@ -629,6 +629,10 @@ pub(crate) fn run_selftests(self: Pin<&mut Self>, pdev: &pci::Device<device::Bou
         ) {
             dev_err!(dev, "self-tests failed: {:?}\n", err);
         }
+
+        if let Err(err) = crate::gsp::rm::run_selftest(dev, &this.gsp_resources.gsp) {
+            dev_err!(dev, "GSP RM self-test failed: {:?}\n", err);
+        }
     }
 }
 
diff --git a/drivers/gpu/nova-core/gsp.rs b/drivers/gpu/nova-core/gsp.rs
index dda58095f40b..8879c9ed99c3 100644
--- a/drivers/gpu/nova-core/gsp.rs
+++ b/drivers/gpu/nova-core/gsp.rs
@@ -25,6 +25,7 @@
 pub(crate) mod commands;
 mod fw;
 mod regs;
+pub(crate) mod rm;
 mod sequencer;
 
 pub(crate) use fw::{
@@ -46,7 +47,11 @@
     gpu::Chipset,
     gsp::{
         cmdq::Cmdq,
-        fw::GspArgumentsPadded, //
+        fw::GspArgumentsPadded,
+        rm::{
+            RmClient,
+            RmClientIdAllocator, //
+        }, //
     },
     num,
     vgpu::VgpuManager, //
@@ -155,6 +160,9 @@ pub(crate) struct Gsp<'gsp> {
     /// Command queue.
     #[pin]
     pub(crate) cmdq: Cmdq<'gsp>,
+    /// RM client handle allocator.
+    #[pin]
+    rm_clients: RmClientIdAllocator,
     /// RM arguments.
     rmargs: Coherent<'gsp, GspArgumentsPadded>,
 }
@@ -177,6 +185,7 @@ pub(crate) fn new(
             // kgspSetupLibosInitArgs_IMPL (creates pLibosInitArgs[] array)
             Ok(try_pin_init!(Self {
                 cmdq <- Cmdq::new(dev, bar),
+                rm_clients <- RmClientIdAllocator::new(),
                 rmargs: Coherent::init(dev, GFP_KERNEL, GspArgumentsPadded::new(&cmdq))?,
                 libos: {
                     let mut libos = CoherentBox::zeroed_slice(
@@ -223,6 +232,12 @@ pub(crate) fn new(
     pub(crate) fn get_static_info(&self) -> Result<commands::GetGspStaticInfoReply> {
         self.cmdq.send_command(commands::GetGspStaticInfo)
     }
+
+    /// Allocates a new GSP-RM root client (`NV01_ROOT`).
+    #[cfg_attr(not(CONFIG_NOVA_CORE_SELFTESTS), expect(dead_code))]
+    pub(crate) fn alloc_client(&self) -> Result<RmClient<'_, 'gsp>> {
+        RmClient::new(&self.cmdq, &self.rm_clients)
+    }
 }
 
 /// Opaque bundle required to unload the GSP. Created by [`Gsp::boot`], consumed by [`Gsp::unload`].
diff --git a/drivers/gpu/nova-core/gsp/commands.rs b/drivers/gpu/nova-core/gsp/commands.rs
index cdbb13674f08..80b8da1ad672 100644
--- a/drivers/gpu/nova-core/gsp/commands.rs
+++ b/drivers/gpu/nova-core/gsp/commands.rs
@@ -5,6 +5,7 @@
     array,
     convert::Infallible,
     ffi::FromBytesUntilNulError,
+    marker::PhantomData,
     ops::Range,
     str::Utf8Error, //
 };
@@ -329,3 +330,185 @@ fn read(
         Ok(UnloadingGuestDriverReply)
     }
 }
+
+/// The `GSP_RM_ALLOC` command for allocating an RM object with typed parameters `P`.
+pub(super) struct RmAlloc<'a, P: AsBytes + FromBytes> {
+    client: u32,
+    parent: u32,
+    object: u32,
+    class: u32,
+    params: &'a P,
+}
+
+impl<'a, P: AsBytes + FromBytes> RmAlloc<'a, P> {
+    /// Creates a new `GSP_RM_ALLOC` command.
+    pub(super) fn new(client: u32, parent: u32, object: u32, class: u32, params: &'a P) -> Self {
+        Self {
+            client,
+            parent,
+            object,
+            class,
+            params,
+        }
+    }
+}
+
+impl<P: AsBytes + FromBytes> CommandToGsp for RmAlloc<'_, P> {
+    const FUNCTION: MsgFunction = MsgFunction::GspRmAlloc;
+    type Command = fw::commands::GspRmAllocHeader;
+    type Reply = RmAllocReply;
+    type InitError = Error;
+
+    fn init(&self) -> impl Init<Self::Command, Self::InitError> {
+        fw::commands::GspRmAllocHeader::init(
+            self.client,
+            self.parent,
+            self.object,
+            self.class,
+            size_of::<P>(),
+        )
+    }
+
+    fn variable_payload_len(&self) -> usize {
+        size_of::<P>()
+    }
+
+    fn init_variable_payload(
+        &self,
+        dst: &mut SBufferIter<core::array::IntoIter<&mut [u8], 2>>,
+    ) -> Result {
+        dst.write_all(self.params.as_bytes())
+    }
+}
+
+/// The reply from the GSP to [`RmAlloc`].
+pub(super) struct RmAllocReply;
+
+impl MessageFromGsp for RmAllocReply {
+    const FUNCTION: MsgFunction = MsgFunction::GspRmAlloc;
+    type InitError = Error;
+    type Message = fw::commands::GspRmAllocHeader;
+
+    fn read(
+        msg: &Self::Message,
+        sbuffer: &mut SBufferIter<array::IntoIter<&[u8], 2>>,
+    ) -> Result<Self, Self::InitError> {
+        msg.status().into_result()?;
+
+        // GSP echoes the allocation parameters in the reply; drain them so the
+        // command queue does not warn about unprocessed bytes.
+        while sbuffer.next().is_some() {}
+
+        Ok(RmAllocReply)
+    }
+}
+
+/// The `GSP_RM_CONTROL` command for invoking an RM control call with typed parameters `P`.
+pub(super) struct RmControl<'a, P: AsBytes + FromBytes + Zeroable> {
+    client: u32,
+    object: u32,
+    cmd: u32,
+    params: &'a P,
+    _reply: PhantomData<P>,
+}
+
+impl<'a, P: AsBytes + FromBytes + Zeroable> RmControl<'a, P> {
+    /// Creates a new `GSP_RM_CONTROL` command.
+    pub(super) fn new(client: u32, object: u32, cmd: u32, params: &'a P) -> Self {
+        Self {
+            client,
+            object,
+            cmd,
+            params,
+            _reply: PhantomData,
+        }
+    }
+}
+
+impl<P: AsBytes + FromBytes + Zeroable> CommandToGsp for RmControl<'_, P> {
+    const FUNCTION: MsgFunction = MsgFunction::GspRmControl;
+    type Command = fw::commands::GspRmControlHeader;
+    type Reply = RmControlReply<P>;
+    type InitError = Error;
+
+    fn init(&self) -> impl Init<Self::Command, Self::InitError> {
+        fw::commands::GspRmControlHeader::init(self.client, self.object, self.cmd, size_of::<P>())
+    }
+
+    fn variable_payload_len(&self) -> usize {
+        size_of::<P>()
+    }
+
+    fn init_variable_payload(
+        &self,
+        dst: &mut SBufferIter<core::array::IntoIter<&mut [u8], 2>>,
+    ) -> Result {
+        dst.write_all(self.params.as_bytes())
+    }
+}
+
+/// The reply from the GSP to [`RmControl`], carrying the updated parameter structure `P`.
+pub(super) struct RmControlReply<P: AsBytes + FromBytes + Zeroable> {
+    /// Output parameters returned by GSP-RM.
+    pub(super) params: P,
+}
+
+impl<P: AsBytes + FromBytes + Zeroable> MessageFromGsp for RmControlReply<P> {
+    const FUNCTION: MsgFunction = MsgFunction::GspRmControl;
+    type InitError = Error;
+    type Message = fw::commands::GspRmControlHeader;
+
+    fn read(
+        msg: &Self::Message,
+        sbuffer: &mut SBufferIter<array::IntoIter<&[u8], 2>>,
+    ) -> Result<Self, Self::InitError> {
+        msg.status().into_result()?;
+
+        let mut params = P::zeroed();
+        sbuffer.read_exact(params.as_bytes_mut())?;
+        while sbuffer.next().is_some() {}
+
+        Ok(Self { params })
+    }
+}
+
+/// The `FREE` command for releasing an RM object handle on the GSP.
+pub(super) struct RmFree {
+    root: u32,
+    object: u32,
+}
+
+impl RmFree {
+    /// Creates a new `FREE` command for `object` belonging to client `root`.
+    pub(super) fn new(root: u32, object: u32) -> Self {
+        Self { root, object }
+    }
+}
+
+impl CommandToGsp for RmFree {
+    const FUNCTION: MsgFunction = MsgFunction::Free;
+    type Command = fw::commands::GspRmFree;
+    type Reply = RmFreeReply;
+    type InitError = Infallible;
+
+    fn init(&self) -> impl Init<Self::Command, Self::InitError> {
+        fw::commands::GspRmFree::new(self.root, self.object)
+    }
+}
+
+/// The reply from the GSP to [`RmFree`].
+pub(super) struct RmFreeReply;
+
+impl MessageFromGsp for RmFreeReply {
+    const FUNCTION: MsgFunction = MsgFunction::Free;
+    type InitError = Error;
+    type Message = fw::commands::GspRmFree;
+
+    fn read(
+        msg: &Self::Message,
+        _sbuffer: &mut SBufferIter<array::IntoIter<&[u8], 2>>,
+    ) -> Result<Self, Self::InitError> {
+        msg.status().into_result()?;
+        Ok(RmFreeReply)
+    }
+}
diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/fw.rs
index 918a7ae809eb..16db2bf9e317 100644
--- a/drivers/gpu/nova-core/gsp/fw.rs
+++ b/drivers/gpu/nova-core/gsp/fw.rs
@@ -285,6 +285,7 @@ pub(crate) enum MsgFunction {
     GetGspStaticInfo = bindings::NV_VGPU_MSG_FUNCTION_GET_GSP_STATIC_INFO,
     GetStaticInfo = bindings::NV_VGPU_MSG_FUNCTION_GET_STATIC_INFO,
     GspInitPostObjGpu = bindings::NV_VGPU_MSG_FUNCTION_GSP_INIT_POST_OBJGPU,
+    GspRmAlloc = bindings::NV_VGPU_MSG_FUNCTION_GSP_RM_ALLOC,
     GspRmControl = bindings::NV_VGPU_MSG_FUNCTION_GSP_RM_CONTROL,
     GspSetSystemInfo = bindings::NV_VGPU_MSG_FUNCTION_GSP_SET_SYSTEM_INFO,
     Log = bindings::NV_VGPU_MSG_FUNCTION_LOG,
@@ -328,6 +329,7 @@ fn try_from(value: u32) -> Result<MsgFunction> {
             bindings::NV_VGPU_MSG_FUNCTION_GSP_INIT_POST_OBJGPU => {
                 Ok(MsgFunction::GspInitPostObjGpu)
             }
+            bindings::NV_VGPU_MSG_FUNCTION_GSP_RM_ALLOC => Ok(MsgFunction::GspRmAlloc),
             bindings::NV_VGPU_MSG_FUNCTION_GSP_RM_CONTROL => Ok(MsgFunction::GspRmControl),
             bindings::NV_VGPU_MSG_FUNCTION_GSP_SET_SYSTEM_INFO => Ok(MsgFunction::GspSetSystemInfo),
             bindings::NV_VGPU_MSG_FUNCTION_LOG => Ok(MsgFunction::Log),
diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
index 567c56fbbfe3..43b893c6be89 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -245,3 +245,233 @@ unsafe impl AsBytes for UnloadingGuestDriver {}
 // SAFETY: This struct only contains integer types for which all bit patterns
 // are valid.
 unsafe impl FromBytes for UnloadingGuestDriver {}
+
+/// RM class identifier for allocating a root client (`NV01_ROOT`).
+pub(crate) const RM_CLASS_ROOT: u32 = bindings::NV01_ROOT;
+
+/// RM class identifier for allocating a device (`NV01_DEVICE_0`).
+pub(crate) const RM_CLASS_DEVICE: u32 = bindings::NV01_DEVICE_0;
+
+/// RM class identifier for allocating a subdevice (`NV20_SUBDEVICE_0`).
+pub(crate) const RM_CLASS_SUBDEVICE: u32 = bindings::NV20_SUBDEVICE_0;
+
+/// Status code returned by GSP-RM object RPCs (`NV_STATUS`).
+#[derive(Clone, Copy, Debug, PartialEq, Eq)]
+#[repr(transparent)]
+pub(crate) struct RmStatus(u32);
+
+impl RmStatus {
+    /// Creates an [`RmStatus`] from a raw firmware status code.
+    pub(crate) const fn from_raw(status: u32) -> Self {
+        Self(status)
+    }
+
+    /// Returns the raw `NV_STATUS` code.
+    #[cfg_attr(not(CONFIG_KUNIT = "y"), expect(dead_code))]
+    pub(crate) const fn raw(self) -> u32 {
+        self.0
+    }
+
+    /// Converts this `NV_STATUS` into a kernel [`Result`].
+    pub(crate) fn into_result(self) -> Result {
+        match self.0 {
+            bindings::NV_OK => Ok(()),
+            bindings::NV_ERR_NOT_READY | bindings::NV_ERR_TIMEOUT_RETRY => Err(EBUSY),
+            bindings::NV_ERR_NO_MEMORY => Err(ENOMEM),
+            _ => Err(EINVAL),
+        }
+    }
+}
+
+/// Header of the `GSP_RM_ALLOC` RPC command and reply.
+#[repr(transparent)]
+pub(crate) struct GspRmAllocHeader {
+    inner: bindings::rpc_gsp_rm_alloc_v03_00,
+}
+
+static_assert!(size_of::<GspRmAllocHeader>() == 32);
+
+impl GspRmAllocHeader {
+    /// Returns an in-place initializer for a `GSP_RM_ALLOC` header.
+    pub(crate) fn init(
+        client: u32,
+        parent: u32,
+        object: u32,
+        class: u32,
+        params_size: usize,
+    ) -> impl Init<Self, Error> {
+        let init_inner = try_init!(bindings::rpc_gsp_rm_alloc_v03_00 {
+            hClient: client,
+            hParent: parent,
+            hObject: object,
+            hClass: class,
+            status: 0,
+            paramsSize: u32::try_from(params_size).map_err(|_| EOVERFLOW)?,
+            flags: 0,
+            reserved: [0; 4],
+            ..Zeroable::init_zeroed()
+        });
+
+        try_init!(Self {
+            inner <- init_inner,
+        })
+    }
+
+    /// Returns the `NV_STATUS` reported by the GSP in the reply header.
+    pub(crate) fn status(&self) -> RmStatus {
+        RmStatus::from_raw(self.inner.status)
+    }
+}
+
+// SAFETY: All fields are plain integers with no implicit padding.
+unsafe impl AsBytes for GspRmAllocHeader {}
+
+// SAFETY: All bit patterns are valid for the integer fields in this header.
+unsafe impl FromBytes for GspRmAllocHeader {}
+
+/// Header of the `GSP_RM_CONTROL` RPC command and reply.
+#[repr(transparent)]
+pub(crate) struct GspRmControlHeader {
+    inner: bindings::rpc_gsp_rm_control_v03_00,
+}
+
+static_assert!(size_of::<GspRmControlHeader>() == 24);
+
+impl GspRmControlHeader {
+    /// Returns an in-place initializer for a `GSP_RM_CONTROL` header.
+    pub(crate) fn init(
+        client: u32,
+        object: u32,
+        cmd: u32,
+        params_size: usize,
+    ) -> impl Init<Self, Error> {
+        let init_inner = try_init!(bindings::rpc_gsp_rm_control_v03_00 {
+            hClient: client,
+            hObject: object,
+            cmd,
+            status: 0,
+            paramsSize: u32::try_from(params_size).map_err(|_| EOVERFLOW)?,
+            flags: 0,
+            ..Zeroable::init_zeroed()
+        });
+
+        try_init!(Self {
+            inner <- init_inner,
+        })
+    }
+
+    /// Returns the `NV_STATUS` reported by the GSP in the reply header.
+    pub(crate) fn status(&self) -> RmStatus {
+        RmStatus::from_raw(self.inner.status)
+    }
+}
+
+// SAFETY: All fields are plain integers with no implicit padding.
+unsafe impl AsBytes for GspRmControlHeader {}
+
+// SAFETY: All bit patterns are valid for the integer fields in this header.
+unsafe impl FromBytes for GspRmControlHeader {}
+
+/// Payload of the `FREE` RM RPC command and reply.
+#[repr(transparent)]
+#[derive(Clone, Copy, Debug, Zeroable)]
+pub(crate) struct GspRmFree(bindings::rpc_free_v03_00);
+
+static_assert!(size_of::<GspRmFree>() == 16);
+
+impl GspRmFree {
+    /// Creates a new `FREE` payload for freeing `object` under `root`.
+    pub(crate) fn new(root: u32, object: u32) -> Self {
+        Self(bindings::rpc_free_v03_00 {
+            params: bindings::NVOS00_PARAMETERS_v03_00 {
+                hRoot: root,
+                hObjectParent: 0,
+                hObjectOld: object,
+                status: 0,
+            },
+        })
+    }
+
+    /// Returns the `NV_STATUS` reported by the GSP in the reply.
+    pub(crate) fn status(&self) -> RmStatus {
+        RmStatus::from_raw(self.0.params.status)
+    }
+}
+
+// SAFETY: All fields are plain integers with no padding.
+unsafe impl AsBytes for GspRmFree {}
+
+// SAFETY: All bit patterns are valid for the integer fields in this struct.
+unsafe impl FromBytes for GspRmFree {}
+
+/// Allocation parameters for an `NV01_ROOT` RM client (`NV0000_ALLOC_PARAMETERS`).
+#[repr(transparent)]
+#[derive(Clone, Copy, Debug, Zeroable)]
+pub(crate) struct RmClientAllocParams(bindings::NV0000_ALLOC_PARAMETERS);
+
+static_assert!(size_of::<RmClientAllocParams>() == 120);
+
+impl RmClientAllocParams {
+    /// Creates allocation parameters for a kernel RM client with `client_handle`.
+    pub(crate) fn new(client_handle: u32) -> Self {
+        Self(bindings::NV0000_ALLOC_PARAMETERS {
+            hClient: client_handle,
+            processID: u32::MAX,
+            processName: [0; 100],
+            __bindgen_padding_0: [0; 4],
+            pOsPidInfo: 0,
+        })
+    }
+}
+
+// SAFETY: Padding is explicit and initialized to zero.
+unsafe impl AsBytes for RmClientAllocParams {}
+
+// SAFETY: All bit patterns are valid for the integer and byte array fields.
+unsafe impl FromBytes for RmClientAllocParams {}
+
+/// Allocation parameters for an `NV01_DEVICE_0` RM device (`NV0080_ALLOC_PARAMETERS`).
+#[repr(transparent)]
+#[derive(Clone, Copy, Debug, Zeroable)]
+pub(crate) struct RmDeviceAllocParams(bindings::NV0080_ALLOC_PARAMETERS);
+
+static_assert!(size_of::<RmDeviceAllocParams>() == 56);
+
+impl RmDeviceAllocParams {
+    /// Creates allocation parameters for device `device_id` under `client_share`.
+    pub(crate) fn new(client_share: u32, device_id: u32) -> Self {
+        Self(bindings::NV0080_ALLOC_PARAMETERS {
+            deviceId: device_id,
+            hClientShare: client_share,
+            ..Zeroable::zeroed()
+        })
+    }
+}
+
+// SAFETY: Padding is explicit and initialized to zero.
+unsafe impl AsBytes for RmDeviceAllocParams {}
+
+// SAFETY: All bit patterns are valid for the integer fields.
+unsafe impl FromBytes for RmDeviceAllocParams {}
+
+/// Allocation parameters for an `NV20_SUBDEVICE_0` RM subdevice (`NV2080_ALLOC_PARAMETERS`).
+#[repr(transparent)]
+#[derive(Clone, Copy, Debug, Zeroable)]
+pub(crate) struct RmSubdeviceAllocParams(bindings::NV2080_ALLOC_PARAMETERS);
+
+static_assert!(size_of::<RmSubdeviceAllocParams>() == 4);
+
+impl RmSubdeviceAllocParams {
+    /// Creates allocation parameters for subdevice `subdevice_id`.
+    pub(crate) fn new(subdevice_id: u32) -> Self {
+        Self(bindings::NV2080_ALLOC_PARAMETERS {
+            subDeviceId: subdevice_id,
+        })
+    }
+}
+
+// SAFETY: This struct contains a single `u32` with no padding.
+unsafe impl AsBytes for RmSubdeviceAllocParams {}
+
+// SAFETY: All bit patterns are valid for `u32`.
+unsafe impl FromBytes for RmSubdeviceAllocParams {}
diff --git a/drivers/gpu/nova-core/gsp/fw/r570_144/bindings.rs b/drivers/gpu/nova-core/gsp/fw/r570_144/bindings.rs
index afe3e007f088..0bf4e6a0a406 100644
--- a/drivers/gpu/nova-core/gsp/fw/r570_144/bindings.rs
+++ b/drivers/gpu/nova-core/gsp/fw/r570_144/bindings.rs
@@ -33,6 +33,13 @@ fn fmt(&self, fmt: &mut ::core::fmt::Formatter<'_>) -> ::core::fmt::Result {
 pub const NV2080_CTRL_GPU_SET_POWER_STATE_GPU_LEVEL_0: u32 = 0;
 pub const NV2080_CTRL_GPU_SET_POWER_STATE_GPU_LEVEL_3: u32 = 3;
 pub const NV2080_CTRL_GPU_SET_POWER_STATE_GPU_LEVEL_7: u32 = 7;
+pub const NV01_ROOT: u32 = 0x0;
+pub const NV01_DEVICE_0: u32 = 0x80;
+pub const NV20_SUBDEVICE_0: u32 = 0x2080;
+pub const NV_OK: u32 = 0x0;
+pub const NV_ERR_NO_MEMORY: u32 = 0x51;
+pub const NV_ERR_NOT_READY: u32 = 0x55;
+pub const NV_ERR_TIMEOUT_RETRY: u32 = 0x66;
 pub const NV_VGPU_MSG_SIGNATURE_VALID: u32 = 1129337430;
 pub const GSP_FW_HEAP_PARAM_OS_SIZE_LIBOS2: u32 = 0;
 pub const GSP_FW_HEAP_PARAM_OS_SIZE_LIBOS3_BAREMETAL: u32 = 23068672;
@@ -982,6 +989,72 @@ pub struct rpc_run_cpu_sequencer_v17_00 {
     pub regSaveArea: [u32_; 8usize],
     pub commandBuffer: __IncompleteArrayField<u32_>,
 }
+#[repr(C)]
+#[derive(Debug, Default, MaybeZeroable)]
+pub struct rpc_gsp_rm_alloc_v03_00 {
+    pub hClient: u32_,
+    pub hParent: u32_,
+    pub hObject: u32_,
+    pub hClass: u32_,
+    pub status: u32_,
+    pub paramsSize: u32_,
+    pub flags: u32_,
+    pub reserved: [u8_; 4usize],
+    pub params: __IncompleteArrayField<u8_>,
+}
+#[repr(C)]
+#[derive(Debug, Default, MaybeZeroable)]
+pub struct rpc_gsp_rm_control_v03_00 {
+    pub hClient: u32_,
+    pub hObject: u32_,
+    pub cmd: u32_,
+    pub status: u32_,
+    pub paramsSize: u32_,
+    pub flags: u32_,
+    pub params: __IncompleteArrayField<u8_>,
+}
+#[repr(C)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+pub struct NVOS00_PARAMETERS_v03_00 {
+    pub hRoot: u32_,
+    pub hObjectParent: u32_,
+    pub hObjectOld: u32_,
+    pub status: u32_,
+}
+#[repr(C)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+pub struct rpc_free_v03_00 {
+    pub params: NVOS00_PARAMETERS_v03_00,
+}
+#[repr(C)]
+#[derive(Debug, Copy, Clone, MaybeZeroable)]
+pub struct NV0000_ALLOC_PARAMETERS {
+    pub hClient: u32_,
+    pub processID: u32_,
+    pub processName: [u8_; 100usize],
+    pub __bindgen_padding_0: [u8; 4usize],
+    pub pOsPidInfo: u64_,
+}
+#[repr(C)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+pub struct NV0080_ALLOC_PARAMETERS {
+    pub deviceId: u32_,
+    pub hClientShare: u32_,
+    pub hTargetClient: u32_,
+    pub hTargetDevice: u32_,
+    pub flags: u32_,
+    pub __bindgen_padding_0: [u8; 4usize],
+    pub vaSpaceSize: u64_,
+    pub vaStartInternal: u64_,
+    pub vaLimitInternal: u64_,
+    pub vaMode: u32_,
+    pub __bindgen_padding_1: [u8; 4usize],
+}
+#[repr(C)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+pub struct NV2080_ALLOC_PARAMETERS {
+    pub subDeviceId: u32_,
+}
 pub const GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_REG_WRITE: GSP_SEQ_BUF_OPCODE = 0;
 pub const GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_REG_MODIFY: GSP_SEQ_BUF_OPCODE = 1;
 pub const GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_REG_POLL: GSP_SEQ_BUF_OPCODE = 2;
diff --git a/drivers/gpu/nova-core/gsp/rm.rs b/drivers/gpu/nova-core/gsp/rm.rs
new file mode 100644
index 000000000000..a059dafdb2ac
--- /dev/null
+++ b/drivers/gpu/nova-core/gsp/rm.rs
@@ -0,0 +1,639 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+//! GSP-RM object allocation, control, and client/device lifecycle management.
+//!
+//! GSP-RM organizes GPU resources in a handle hierarchy rooted at an RM client
+//! (`NV01_ROOT`), with child devices (`NV01_DEVICE_0`), subdevices
+//! (`NV20_SUBDEVICE_0`), and engine or memory objects underneath.
+//!
+//! This module models that hierarchy using Rust lifetimes and RAII:
+//! - [`RmClient`] borrows the [`Cmdq`] and [`RmClientIdAllocator`] from [`Gsp`].
+//! - [`RmDevice`] borrows its parent [`RmClient`].
+//! - [`RmSubdevice`] borrows its parent [`RmDevice`].
+//! - [`RmObject`] represents an arbitrary child object borrowing its [`RmClient`].
+//!
+//! Dropping any handle automatically issues a `FREE` RPC to GSP-RM, and the
+//! borrow hierarchy guarantees child objects are always freed before their
+//! parent device and client.
+
+use kernel::{
+    id_pool::IdPool,
+    new_mutex,
+    prelude::*,
+    sync::Mutex,
+    transmute::{
+        AsBytes,
+        FromBytes, //
+    }, //
+};
+
+use crate::gsp::{
+    cmdq::Cmdq,
+    commands::{
+        RmAlloc,
+        RmControl,
+        RmFree, //
+    },
+    fw::commands::{
+        RmClientAllocParams,
+        RmDeviceAllocParams,
+        RmSubdeviceAllocParams,
+        RM_CLASS_DEVICE,
+        RM_CLASS_ROOT,
+        RM_CLASS_SUBDEVICE, //
+    }, //
+};
+
+/// Base prefix for RM client handles allocated by nova-core.
+const RM_CLIENT_HANDLE_BASE: u32 = 0xc1d0_0000;
+
+/// Mask covering the 16-bit client ID encoded in an RM client handle.
+const RM_CLIENT_ID_MASK: u32 = 0x0000_ffff;
+
+/// Maximum number of concurrent RM client handles supported per GPU.
+const RM_CLIENT_MAX_IDS: usize = (RM_CLIENT_ID_MASK as usize) + 1;
+
+/// Fixed RM handle used for the primary device object under a client.
+const RM_DEVICE_HANDLE: RmHandle = RmHandle::new(0xde1d_0000);
+
+/// Fixed RM handle used for the primary subdevice object under a device.
+const RM_SUBDEVICE_HANDLE: RmHandle = RmHandle::new(0x5d1d_0000);
+
+/// Strongly typed GSP-RM object handle (`NvHandle`).
+#[derive(Clone, Copy, Debug, PartialEq, Eq, PartialOrd, Ord)]
+#[repr(transparent)]
+pub(crate) struct RmHandle(u32);
+
+impl RmHandle {
+    /// Creates an [`RmHandle`] from a raw 32-bit RM handle value.
+    pub(crate) const fn new(raw: u32) -> Self {
+        Self(raw)
+    }
+
+    /// Returns the raw 32-bit RM handle value.
+    pub(crate) const fn raw(self) -> u32 {
+        self.0
+    }
+
+    /// Encodes a client ID in `0..=0xffff` into a client [`RmHandle`].
+    ///
+    /// # Errors
+    ///
+    /// Returns `EINVAL` if `id` exceeds [`RM_CLIENT_ID_MASK`].
+    pub(crate) const fn client_from_id(id: u32) -> Result<Self> {
+        if id > RM_CLIENT_ID_MASK {
+            return Err(EINVAL);
+        }
+
+        Ok(Self(RM_CLIENT_HANDLE_BASE | id))
+    }
+
+    /// Extracts the client ID from a client [`RmHandle`], or [`None`] if the
+    /// handle does not carry the client prefix.
+    pub(crate) const fn client_id(self) -> Option<usize> {
+        if (self.0 & !RM_CLIENT_ID_MASK) == RM_CLIENT_HANDLE_BASE {
+            Some((self.0 & RM_CLIENT_ID_MASK) as usize)
+        } else {
+            None
+        }
+    }
+}
+
+/// Thread-safe allocator and recycler for RM client IDs backed by [`IdPool`].
+#[pin_data]
+pub(crate) struct RmClientIdAllocator {
+    #[pin]
+    pool: Mutex<IdPool>,
+}
+
+impl RmClientIdAllocator {
+    /// Creates an in-place initializer for an [`RmClientIdAllocator`].
+    pub(crate) fn new() -> impl PinInit<Self> {
+        pin_init!(Self {
+            pool <- new_mutex!(IdPool::new(), "nova_rm_client_ids"),
+        })
+    }
+
+    /// Allocates an unused client ID and returns its encoded [`RmHandle`].
+    ///
+    /// Grows the underlying [`IdPool`] outside the mutex if all currently
+    /// tracked slots are occupied.
+    ///
+    /// # Errors
+    ///
+    /// - `ENOSPC` if all [`RM_CLIENT_MAX_IDS`] client handles are in use.
+    /// - `ENOMEM` if growing the backing bitmap fails.
+    pub(crate) fn alloc(&self) -> Result<RmHandle> {
+        loop {
+            let mut pool = self.pool.lock();
+            if let Some(unused) = pool.find_unused_id(0) {
+                if unused.as_usize() >= RM_CLIENT_MAX_IDS {
+                    return Err(ENOSPC);
+                }
+                let id = unused.as_u32();
+                let _ = unused.acquire();
+                return RmHandle::client_from_id(id);
+            }
+
+            if pool.capacity() >= RM_CLIENT_MAX_IDS {
+                return Err(ENOSPC);
+            }
+
+            let grow_req = pool.grow_request().ok_or(ENOSPC)?;
+            drop(pool);
+
+            let resizer = grow_req.realloc(GFP_KERNEL)?;
+            self.pool.lock().grow(resizer);
+        }
+    }
+
+    /// Releases a previously allocated client [`RmHandle`] back to the pool.
+    pub(crate) fn free(&self, handle: RmHandle) {
+        if let Some(id) = handle.client_id() {
+            self.pool.lock().release_id(id);
+        }
+    }
+}
+
+/// RAII handle to a GSP-RM root client (`NV01_ROOT`).
+///
+/// Dropping this handle sends a `FREE` RPC to GSP-RM and recycles its client ID.
+pub(crate) struct RmClient<'a, 'gsp> {
+    cmdq: &'a Cmdq<'gsp>,
+    allocator: &'a RmClientIdAllocator,
+    handle: RmHandle,
+}
+
+impl<'a, 'gsp> RmClient<'a, 'gsp> {
+    /// Allocates a new GSP-RM root client (`NV01_ROOT`).
+    pub(super) fn new(cmdq: &'a Cmdq<'gsp>, allocator: &'a RmClientIdAllocator) -> Result<Self> {
+        let handle = allocator.alloc()?;
+        let params = RmClientAllocParams::new(handle.raw());
+
+        if let Err(e) = cmdq.send_command(RmAlloc::new(
+            handle.raw(),
+            handle.raw(),
+            handle.raw(),
+            RM_CLASS_ROOT,
+            &params,
+        )) {
+            allocator.free(handle);
+            return Err(e);
+        }
+
+        Ok(Self {
+            cmdq,
+            allocator,
+            handle,
+        })
+    }
+
+    /// Returns this client's [`RmHandle`].
+    pub(crate) const fn handle(&self) -> RmHandle {
+        self.handle
+    }
+
+    /// Allocates an RM device (`NV01_DEVICE_0`) belonging to this client.
+    #[cfg_attr(not(CONFIG_NOVA_CORE_SELFTESTS), expect(dead_code))]
+    pub(crate) fn alloc_device(&self, device_id: u32) -> Result<RmDevice<'_, 'gsp>> {
+        RmDevice::new(self, device_id)
+    }
+
+    /// Allocates an arbitrary RM child object under `parent` using typed parameters `P`.
+    #[expect(dead_code)]
+    pub(crate) fn alloc_object<P: AsBytes + FromBytes>(
+        &self,
+        parent: RmHandle,
+        object: RmHandle,
+        class: u32,
+        params: &P,
+    ) -> Result<RmObject<'_, 'gsp>> {
+        self.cmdq.send_command(RmAlloc::new(
+            self.handle.raw(),
+            parent.raw(),
+            object.raw(),
+            class,
+            params,
+        ))?;
+
+        Ok(RmObject {
+            cmdq: self.cmdq,
+            client_handle: self.handle,
+            handle: object,
+        })
+    }
+
+    /// Invokes a `GSP_RM_CONTROL` call targeting `object` under this client.
+    #[expect(dead_code)]
+    pub(crate) fn control<P: AsBytes + FromBytes + Zeroable>(
+        &self,
+        object: RmHandle,
+        cmd: u32,
+        params: &P,
+    ) -> Result<P> {
+        let reply =
+            self.cmdq
+                .send_command(RmControl::new(self.handle.raw(), object.raw(), cmd, params))?;
+
+        Ok(reply.params)
+    }
+}
+
+impl Drop for RmClient<'_, '_> {
+    fn drop(&mut self) {
+        let _ = self
+            .cmdq
+            .send_command(RmFree::new(self.handle.raw(), self.handle.raw()));
+        self.allocator.free(self.handle);
+    }
+}
+
+/// RAII handle to a GSP-RM device (`NV01_DEVICE_0`).
+///
+/// Borrows its parent [`RmClient`] so the device is always freed before its client.
+#[cfg_attr(not(CONFIG_NOVA_CORE_SELFTESTS), expect(dead_code))]
+pub(crate) struct RmDevice<'a, 'gsp> {
+    cmdq: &'a Cmdq<'gsp>,
+    client_handle: RmHandle,
+    handle: RmHandle,
+}
+
+#[cfg_attr(not(CONFIG_NOVA_CORE_SELFTESTS), expect(dead_code))]
+impl<'a, 'gsp> RmDevice<'a, 'gsp> {
+    /// Allocates an `NV01_DEVICE_0` object under `client`.
+    fn new(client: &'a RmClient<'_, 'gsp>, device_id: u32) -> Result<Self> {
+        let handle = RM_DEVICE_HANDLE;
+        let client_handle = client.handle();
+        let params = RmDeviceAllocParams::new(client_handle.raw(), device_id);
+
+        client.cmdq.send_command(RmAlloc::new(
+            client_handle.raw(),
+            client_handle.raw(),
+            handle.raw(),
+            RM_CLASS_DEVICE,
+            &params,
+        ))?;
+
+        Ok(Self {
+            cmdq: client.cmdq,
+            client_handle,
+            handle,
+        })
+    }
+
+    /// Returns this device's [`RmHandle`].
+    pub(crate) const fn handle(&self) -> RmHandle {
+        self.handle
+    }
+
+    /// Allocates an RM subdevice (`NV20_SUBDEVICE_0`) belonging to this device.
+    pub(crate) fn alloc_subdevice(&self, subdevice_id: u32) -> Result<RmSubdevice<'_, 'gsp>> {
+        RmSubdevice::new(self, subdevice_id)
+    }
+
+    /// Invokes a `GSP_RM_CONTROL` call targeting this device.
+    #[expect(dead_code)]
+    pub(crate) fn control<P: AsBytes + FromBytes + Zeroable>(
+        &self,
+        cmd: u32,
+        params: &P,
+    ) -> Result<P> {
+        let reply = self.cmdq.send_command(RmControl::new(
+            self.client_handle.raw(),
+            self.handle.raw(),
+            cmd,
+            params,
+        ))?;
+
+        Ok(reply.params)
+    }
+}
+
+impl Drop for RmDevice<'_, '_> {
+    fn drop(&mut self) {
+        let _ = self
+            .cmdq
+            .send_command(RmFree::new(self.client_handle.raw(), self.handle.raw()));
+    }
+}
+
+/// RAII handle to a GSP-RM subdevice (`NV20_SUBDEVICE_0`).
+///
+/// Borrows its parent [`RmDevice`] so the subdevice is always freed before its device.
+#[cfg_attr(not(CONFIG_NOVA_CORE_SELFTESTS), expect(dead_code))]
+pub(crate) struct RmSubdevice<'a, 'gsp> {
+    cmdq: &'a Cmdq<'gsp>,
+    client_handle: RmHandle,
+    handle: RmHandle,
+}
+
+#[cfg_attr(not(CONFIG_NOVA_CORE_SELFTESTS), expect(dead_code))]
+impl<'a, 'gsp> RmSubdevice<'a, 'gsp> {
+    /// Allocates an `NV20_SUBDEVICE_0` object under `device`.
+    fn new(device: &'a RmDevice<'_, 'gsp>, subdevice_id: u32) -> Result<Self> {
+        let handle = RM_SUBDEVICE_HANDLE;
+        let params = RmSubdeviceAllocParams::new(subdevice_id);
+        let client_handle = device.client_handle;
+
+        device.cmdq.send_command(RmAlloc::new(
+            client_handle.raw(),
+            device.handle().raw(),
+            handle.raw(),
+            RM_CLASS_SUBDEVICE,
+            &params,
+        ))?;
+
+        Ok(Self {
+            cmdq: device.cmdq,
+            client_handle,
+            handle,
+        })
+    }
+
+    /// Returns this subdevice's [`RmHandle`].
+    pub(crate) const fn handle(&self) -> RmHandle {
+        self.handle
+    }
+
+    /// Invokes a `GSP_RM_CONTROL` call targeting this subdevice.
+    #[expect(dead_code)]
+    pub(crate) fn control<P: AsBytes + FromBytes + Zeroable>(
+        &self,
+        cmd: u32,
+        params: &P,
+    ) -> Result<P> {
+        let reply = self.cmdq.send_command(RmControl::new(
+            self.client_handle.raw(),
+            self.handle.raw(),
+            cmd,
+            params,
+        ))?;
+
+        Ok(reply.params)
+    }
+}
+
+impl Drop for RmSubdevice<'_, '_> {
+    fn drop(&mut self) {
+        let _ = self
+            .cmdq
+            .send_command(RmFree::new(self.client_handle.raw(), self.handle.raw()));
+    }
+}
+
+/// RAII handle to an arbitrary child RM object allocated under an [`RmClient`].
+#[expect(dead_code)]
+pub(crate) struct RmObject<'a, 'gsp> {
+    cmdq: &'a Cmdq<'gsp>,
+    client_handle: RmHandle,
+    handle: RmHandle,
+}
+
+#[expect(dead_code)]
+impl RmObject<'_, '_> {
+    /// Returns this object's [`RmHandle`].
+    pub(crate) const fn handle(&self) -> RmHandle {
+        self.handle
+    }
+
+    /// Invokes a `GSP_RM_CONTROL` call targeting this object.
+    pub(crate) fn control<P: AsBytes + FromBytes + Zeroable>(
+        &self,
+        cmd: u32,
+        params: &P,
+    ) -> Result<P> {
+        let reply = self.cmdq.send_command(RmControl::new(
+            self.client_handle.raw(),
+            self.handle.raw(),
+            cmd,
+            params,
+        ))?;
+
+        Ok(reply.params)
+    }
+}
+
+impl Drop for RmObject<'_, '_> {
+    fn drop(&mut self) {
+        let _ = self
+            .cmdq
+            .send_command(RmFree::new(self.client_handle.raw(), self.handle.raw()));
+    }
+}
+
+/// Probe-time self-test verifying RM client, device, and subdevice allocation
+/// and teardown against the booted GSP.
+#[cfg(CONFIG_NOVA_CORE_SELFTESTS)]
+pub(crate) fn run_selftest(
+    dev: &kernel::device::Device<kernel::device::Bound>,
+    gsp: &crate::gsp::Gsp<'_>,
+) -> Result {
+    dev_info!(dev, "GSP RM: Starting client/device self-test...\n");
+
+    let client = gsp.alloc_client()?;
+    let device = client.alloc_device(0)?;
+    let subdevice = device.alloc_subdevice(0)?;
+
+    dev_info!(
+        dev,
+        "GSP RM: Allocated client={:#x}, device={:#x}, subdevice={:#x}\n",
+        client.handle().raw(),
+        device.handle().raw(),
+        subdevice.handle().raw()
+    );
+
+    drop(subdevice);
+    drop(device);
+    drop(client);
+
+    dev_info!(dev, "GSP RM: Self-test PASSED\n");
+    Ok(())
+}
+
+#[kunit_tests(nova_core_gsp_rm)]
+mod tests {
+    use super::*;
+
+    use crate::{
+        gsp::{
+            cmdq::{
+                CommandToGsp,
+                MessageFromGsp, //
+            },
+            commands::{
+                RmAllocReply,
+                RmControlReply,
+                RmFreeReply, //
+            },
+            fw::commands::{
+                GspRmAllocHeader,
+                GspRmControlHeader,
+                GspRmFree,
+                RmStatus, //
+            }, //
+        },
+        sbuffer::SBufferIter, //
+    };
+
+    #[repr(C)]
+    #[derive(Clone, Copy, Debug, PartialEq, Eq, Zeroable)]
+    struct TestCtrlParams {
+        arg: u32,
+        out: u32,
+    }
+
+    // SAFETY: `TestCtrlParams` consists only of two `u32` fields with no padding.
+    unsafe impl AsBytes for TestCtrlParams {}
+
+    // SAFETY: All bit patterns are valid for `u32` fields.
+    unsafe impl FromBytes for TestCtrlParams {}
+
+    #[test]
+    fn handle_client_encoding_and_bounds() -> Result {
+        let h0 = RmHandle::client_from_id(0)?;
+        assert_eq!(h0.raw(), 0xc1d0_0000);
+        assert_eq!(h0.client_id(), Some(0));
+
+        let hmax = RmHandle::client_from_id(0xffff)?;
+        assert_eq!(hmax.raw(), 0xc1d0_ffff);
+        assert_eq!(hmax.client_id(), Some(0xffff));
+
+        assert_eq!(RmHandle::client_from_id(0x1_0000), Err(EINVAL));
+        assert_eq!(RM_DEVICE_HANDLE.client_id(), None);
+        assert_eq!(RM_SUBDEVICE_HANDLE.client_id(), None);
+
+        Ok(())
+    }
+
+    #[test]
+    fn client_id_allocator_recycles_and_grows() -> Result {
+        let alloc = KBox::pin_init(RmClientIdAllocator::new(), GFP_KERNEL)?;
+
+        // Allocate beyond the initial inline IdPool capacity (64) to exercise growth.
+        let mut handles = KVec::with_capacity(80, GFP_KERNEL)?;
+        for expected in 0..80u32 {
+            let h = alloc.alloc()?;
+            assert_eq!(h, RmHandle::client_from_id(expected)?);
+            handles.push(h, GFP_KERNEL)?;
+        }
+
+        // Release an ID in the middle and verify it is recycled first.
+        alloc.free(handles[17]);
+        let reused = alloc.alloc()?;
+        assert_eq!(reused, RmHandle::client_from_id(17)?);
+
+        // Clean up all allocated handles.
+        for h in handles {
+            alloc.free(h);
+        }
+
+        // Slot 0 should now be available again.
+        assert_eq!(alloc.alloc()?, RmHandle::client_from_id(0)?);
+
+        Ok(())
+    }
+
+    #[test]
+    fn rm_status_mapping() {
+        assert_eq!(RmStatus::from_raw(0x0).into_result(), Ok(()));
+        assert_eq!(RmStatus::from_raw(0x51).into_result(), Err(ENOMEM));
+        assert_eq!(RmStatus::from_raw(0x55).into_result(), Err(EBUSY));
+        assert_eq!(RmStatus::from_raw(0x66).into_result(), Err(EBUSY));
+        assert_eq!(RmStatus::from_raw(0xdead_beef).into_result(), Err(EINVAL));
+        assert_eq!(RmStatus::from_raw(0x55).raw(), 0x55);
+    }
+
+    #[test]
+    fn rm_alloc_and_free_serialization() -> Result {
+        let client = RmHandle::client_from_id(3)?;
+        let params = RmClientAllocParams::new(client.raw());
+        let cmd = RmAlloc::new(
+            client.raw(),
+            client.raw(),
+            client.raw(),
+            RM_CLASS_ROOT,
+            &params,
+        );
+
+        assert_eq!(cmd.variable_payload_len(), size_of::<RmClientAllocParams>());
+        let mut payload = KVec::zeroed(cmd.variable_payload_len(), GFP_KERNEL)?;
+        let mut sbuf = SBufferIter::new_writer([payload.as_mut_slice(), &mut []]);
+        cmd.init_variable_payload(&mut sbuf)?;
+        assert!(sbuf.is_empty());
+        drop(sbuf);
+        assert_eq!(payload.as_slice(), params.as_bytes());
+
+        // Verify reply decoding drains trailing echoed parameter bytes.
+        let ok_hdr = KBox::init(
+            GspRmAllocHeader::init(
+                client.raw(),
+                client.raw(),
+                client.raw(),
+                RM_CLASS_ROOT,
+                size_of::<RmClientAllocParams>(),
+            ),
+            GFP_KERNEL,
+        )?;
+        let mut reply_sbuf = SBufferIter::new_reader([payload.as_slice(), &[]]);
+        let _ = RmAllocReply::read(&ok_hdr, &mut reply_sbuf)?;
+        assert!(reply_sbuf.is_empty());
+
+        // Verify RmFree reply handling.
+        let free_ok = GspRmFree::new(client.raw(), RM_DEVICE_HANDLE.raw());
+        let mut empty = SBufferIter::new_reader([&[][..], &[][..]]);
+        let _ = RmFreeReply::read(&free_ok, &mut empty)?;
+
+        Ok(())
+    }
+
+    #[test]
+    fn rm_control_roundtrip_and_error() -> Result {
+        let client = RmHandle::client_from_id(1)?;
+        let req = TestCtrlParams {
+            arg: 0x1234_5678,
+            out: 0,
+        };
+        let cmd = RmControl::new(client.raw(), RM_SUBDEVICE_HANDLE.raw(), 0x2080_0101, &req);
+
+        assert_eq!(cmd.variable_payload_len(), size_of::<TestCtrlParams>());
+        let mut req_buf = [0u8; size_of::<TestCtrlParams>()];
+        let mut wbuf = SBufferIter::new_writer([&mut req_buf[..], &mut []]);
+        cmd.init_variable_payload(&mut wbuf)?;
+        drop(wbuf);
+        assert_eq!(&req_buf, req.as_bytes());
+
+        // Simulate a reply carrying updated output parameters split across slices.
+        let expected = TestCtrlParams {
+            arg: 0x1234_5678,
+            out: 0xcafe_babe,
+        };
+        let hdr = KBox::init(
+            GspRmControlHeader::init(
+                client.raw(),
+                RM_SUBDEVICE_HANDLE.raw(),
+                0x2080_0101,
+                size_of::<TestCtrlParams>(),
+            ),
+            GFP_KERNEL,
+        )?;
+        let (p1, p2) = expected.as_bytes().split_at(3);
+        let mut rbuf = SBufferIter::new_reader([p1, p2]);
+        let reply = RmControlReply::<TestCtrlParams>::read(&hdr, &mut rbuf)?;
+        assert_eq!(reply.params, expected);
+        assert!(rbuf.is_empty());
+
+        // Simulate a non-zero NV_STATUS error in reply header (`NV_ERR_NO_MEMORY`).
+        let mut err_hdr_bytes = [0u8; size_of::<GspRmControlHeader>()];
+        err_hdr_bytes.copy_from_slice(hdr.as_bytes());
+        // `status` is the 4th `u32` field (byte offset 12) in `rpc_gsp_rm_control_v03_00`.
+        err_hdr_bytes[12..16].copy_from_slice(&0x51u32.to_le_bytes());
+        let err_hdr = GspRmControlHeader::from_bytes(&err_hdr_bytes).ok_or(EIO)?;
+        let mut rbuf2 = SBufferIter::new_reader([p1, p2]);
+        assert!(matches!(
+            RmControlReply::<TestCtrlParams>::read(err_hdr, &mut rbuf2),
+            Err(ENOMEM)
+        ));
+
+        Ok(())
+    }
+}
diff --git a/drivers/gpu/nova-core/sbuffer.rs b/drivers/gpu/nova-core/sbuffer.rs
index 3a41d224c77a..b8c01104c255 100644
--- a/drivers/gpu/nova-core/sbuffer.rs
+++ b/drivers/gpu/nova-core/sbuffer.rs
@@ -146,7 +146,6 @@ fn get_slice(&mut self, len: usize) -> Option<&'a [u8]> {
 
     /// Ideally we would implement `Read`, but it is not available in `core`.
     /// So mimic `std::io::Read::read_exact`.
-    #[expect(unused)]
     pub(crate) fn read_exact(&mut self, mut dst: &mut [u8]) -> Result {
         while !dst.is_empty() {
             match self.get_slice(dst.len()) {

base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
-- 
2.56.1


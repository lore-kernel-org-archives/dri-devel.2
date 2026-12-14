Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA1F0606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 00:00:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=Huxz1PLM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2746F10FB41;
	Tue, 15 Dec 2026 00:00:15 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5D16110FB26
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 00:00:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 372C4413F0;
 Tue, 15 Dec 2026 00:00:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797292808;
 b=XTT1NcYOYiCHbp+e2BDN7oHuOO+FbKNWnk5h/AJo0sE0aKgZEopNa5OTC++f5CiWpRA4
 G5tWJWvbQUfA4BcIgJ8tSFT81gu9ztma26WN05GPtQtWAsZszGJ9h9huGJljAIvx5wsJw
 m9S/quvAdl9qR17OzomjJmSAjpJCZVGC4tPIrIdpQ6p5vSVGN1KkJnkE9CvO8AvEi5+3r
 0Ils+bU6xBxtstYVleu/llSfPnvXERTTAvKdOxxvwvPH1lNW5hjAt1nEdqL9rqb5xARWI
 xBPVisngFbMz1DjEAnHRNIzGD2Oq2eSs9qbHMSB3NQNhObs5iiXNuPeFYpuhQ+WmNKg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797292808;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received;
 bh=k5ndgi+lPEFpACnoI9H0uaeq5wVZsrQ7x2lfU8OHRIw=;
 b=Yt5HWqVvZpRRbWbAFKopEvMCxe6xh9+bOUQiCL8U4Qr1KeTP89U+dnxZmDdIhHb4arr2
 60v/+LcBcYvU72AclCFmSYldYVaz1so12uroRzzev1A55JFaeMoA1R94aZnWpLneN8E2j
 e8rMj0dRyVdIKGTO4lDV7fo6EZSf8qjkoTIh4ANynj614UFa9MWC/htHRSzDLccLl3v1E
 cprLkIdXIlESnVz+Cg5Eqi45SPh9ioxWdnX9NMcPKoCWL4LGlGX9m6cLmCWHnsG6ia7vy
 2+JWHsAh8hhmBWOMA4y1flHQE5e8z+82rwprI1Rl2ZniZSc0tXW5Yg+On1PyD6cungQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id F069E1F00936;
 Tue, 15 Dec 2026 00:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.dev; s=korg;
 t=1797292808; bh=k5ndgi+lPEFpACnoI9H0uaeq5wVZsrQ7x2lfU8OHRIw=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=Huxz1PLM5ykjdPXfuCGEvl1WmxIe+H0Rule+dCnJcYUWvYW8WyaApQjVlobMZsj6j
 hGl91z7T2I+7meCqx+tOufyNo/iKBn0ndBzUVSUam+rz/t8bQ5SX/3mcEPbmJVv82A
 1pkRtV3tkSREW0auTj/HpQi1OJZTH+VgvbgvpbgQ=
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 76B1B53E16;
 Tue, 15 Dec 2026 00:00:05 +0000 (UTC)
From: Alvin Sun <alvin.sun@linux.dev>
Date: Tue, 15 Dec 2026 07:47:47 +0800
Subject: [PATCH v8 4/9] drm/tyr: add per-file VM pool
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-tyr-ioctls-v8-4-d37cfdea70e6@linux.dev>
References: <20261215-tyr-ioctls-v8-0-d37cfdea70e6@linux.dev>
In-Reply-To: <20261215-tyr-ioctls-v8-0-d37cfdea70e6@linux.dev>
To: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Lyude Paul <lyude@redhat.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: Sami Tolvanen <samitolvanen@google.com>, rust-for-linux@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, Ke Sun <sunke@kylinos.cn>, 
 Alvin Sun <alvin.sun@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797292802; l=6321;
 i=alvin.sun@linux.dev; s=20260317; h=from:subject:message-id;
 bh=dp4C90aaN3phBq4gS0e8dqRp9F8N8MG9ARd/kvk7/U4=;
 b=bV5X42D5dvbpYGRZ0iQVEnOX34l1zqtlVU7cih32VYt+1bm1NvnunmJSRJIIMozcgM207OFD/
 5XCvW5I5jAwDFVNdaCpA9F5j+N6TjAtDofvLWj4R0KCPa2VOE4lvTEq
X-Developer-Key: i=alvin.sun@linux.dev; a=ed25519;
 pk=CHcwQp8GSoj25V/L1ZWNSQjWp9eSIb0s9LKr0Nm3WuE=
X-Endpoint-Received: by B4 Relay for alvin.sun@linux.dev/20260317 with
 auth_id=684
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Userspace needs multiple independent GPU address spaces per file,
addressed by ID through the VM ioctls as in Panthor. Store them in an
XArray keyed by IDs from an IdPool, capped at 32 as in Panthor. On
failure the returned error carries the VM to tear down: the clone that
was not stored yet, or the original on an ID conflict. An aborted
creation thus never leaks a VM. The pool kills every VM still stored
when the file closes.

Signed-off-by: Alvin Sun <alvin.sun@linux.dev>
---
 drivers/gpu/drm/tyr/vm.rs | 135 +++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 134 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/tyr/vm.rs b/drivers/gpu/drm/tyr/vm.rs
index 2177ccd2f631c..81fad916241e0 100644
--- a/drivers/gpu/drm/tyr/vm.rs
+++ b/drivers/gpu/drm/tyr/vm.rs
@@ -11,6 +11,7 @@
 use core::ops::Range;
 
 use kernel::{
+    alloc::AllocError,
     device::{
         Bound,
         Device, //
@@ -33,6 +34,7 @@
         }, //
     },
     fmt,
+    id_pool::IdPool,
     impl_flags,
     io::PhysAddr,
     iommu::pgtable::{
@@ -53,7 +55,11 @@
         Arc,
         Mutex, //
     },
-    uapi, //
+    uapi,
+    xarray::{
+        AllocKind,
+        XArray, //
+    }, //
 };
 
 use crate::{
@@ -1182,3 +1188,130 @@ fn pt_unmap_mapped(dev: &Device, pt: &IoPageTable<'_, ARM64LPAES1>, range: Range
         None => Ok(()),
     }
 }
+
+/// Maximum number of VMs a single file may hold, matching panthor's
+/// `PANTHOR_MAX_VMS_PER_FILE`.
+const MAX_VMS_PER_FILE: usize = 32;
+
+/// Per-open-file pool of VMs.
+#[pin_data(PinnedDrop)]
+pub(crate) struct VmPool<'a> {
+    #[pin]
+    ids: Mutex<IdPool>,
+    #[pin]
+    vms: XArray<Arc<Vm<'a, 'a>>>,
+}
+
+/// Error returned when a VM cannot be added to the pool. The caller
+/// owns the teardown of the VM in [`AddError::vm`].
+pub(crate) struct AddError<'a> {
+    #[expect(dead_code)]
+    pub(crate) error: Error,
+    #[expect(dead_code)]
+    pub(crate) vm: Arc<Vm<'a, 'a>>,
+}
+
+impl<'a> VmPool<'a> {
+    /// Creates a new [`VmPool`].
+    ///
+    /// IDs start at 1, so [`MAX_VMS_PER_FILE`] + 1 slots are needed.
+    #[expect(dead_code)]
+    pub(crate) fn new() -> Result<impl PinInit<Self>, AllocError> {
+        let ids = IdPool::with_capacity(MAX_VMS_PER_FILE + 1, GFP_KERNEL)?;
+        Ok(pin_init!(Self {
+            ids <- new_mutex!(ids),
+            vms <- XArray::new(AllocKind::Alloc),
+        }))
+    }
+
+    /// Stores the VM and returns the allocated ID.
+    ///
+    /// On failure - ID space exhausted or a store failure - the VM is
+    /// returned in an [`AddError`] so the caller owns the teardown.
+    // TODO: allocate IDs with the XArray directly (once it grows range
+    // allocation, the equivalent of C's `XA_LIMIT`) and drop the IdPool.
+    #[expect(dead_code)]
+    pub(crate) fn add(&self, vm: Arc<Vm<'a, 'a>>) -> Result<u32, AddError<'a>> {
+        let id32 = {
+            let mut ids = self.ids.lock();
+            match ids.find_unused_id(1) {
+                Some(unused) => {
+                    let id32 = unused.as_u32();
+                    unused.acquire();
+                    id32
+                }
+                None => return Err(AddError { error: EBUSY, vm }),
+            }
+        };
+
+        let mut vms = self.vms.lock();
+        match vms.store(usize::from_safe_cast(id32), vm.clone(), GFP_KERNEL) {
+            Ok(prev_vm) => {
+                if let Some(prev_vm) = prev_vm {
+                    // An existing VM at the freshly allocated slot means the
+                    // IdPool and the XArray are out of sync: the stored VM is
+                    // a pool entry, so the pool kills it and the caller's VM
+                    // is returned for teardown.
+                    drop(vms.remove(usize::from_safe_cast(id32)));
+                    drop(vms);
+                    prev_vm.kill();
+                    self.ids.lock().release_id(usize::from_safe_cast(id32));
+                    dev_err!(vm.dev(), "VM id {id32} marked free but still in use\n");
+                    return Err(AddError { error: EBUSY, vm });
+                }
+                Ok(id32)
+            }
+            Err(err) => {
+                // Drop the XArray spinlock before acquiring the `ids` mutex.
+                drop(vms);
+                // Release the pooled id; the VM never entered the pool, so it
+                // is returned to the caller for teardown.
+                self.ids.lock().release_id(usize::from_safe_cast(id32));
+                Err(AddError {
+                    error: err.error,
+                    vm: err.value,
+                })
+            }
+        }
+    }
+
+    /// Removes and kills the VM with the given ID.
+    #[expect(dead_code)]
+    pub(crate) fn remove(&self, id: u32) -> Result {
+        let mut vms = self.vms.lock();
+        let vm = match vms.remove(usize::from_safe_cast(id)) {
+            Some(vm) => vm,
+            None => return Err(EINVAL),
+        };
+        // Drop the XArray spinlock before killing, since `kill()` may sleep.
+        drop(vms);
+        // Kill the VM before handing the id back to the pool, so a VM is
+        // never reusable while still alive.
+        vm.kill();
+        self.ids.lock().release_id(usize::from_safe_cast(id));
+        Ok(())
+    }
+
+    /// Gets a shared reference to the VM with the given ID.
+    #[expect(dead_code)]
+    pub(crate) fn get(&self, id: u32) -> Option<Arc<Vm<'a, 'a>>> {
+        let vms = self.vms.lock();
+        let borrow = vms.get(usize::from_safe_cast(id))?;
+        Some(Arc::from(borrow))
+    }
+}
+
+#[pinned_drop]
+impl PinnedDrop for VmPool<'_> {
+    fn drop(self: Pin<&mut Self>) {
+        // Kill every VM left in the pool. The ID range is bounded by
+        // `MAX_VMS_PER_FILE`, so this loop is cheap and runs at file close.
+        for id in 1..=MAX_VMS_PER_FILE {
+            // Release the XArray lock guard before killing: `kill()` may sleep.
+            let vm = self.vms.lock().remove(id);
+            if let Some(vm) = vm {
+                vm.kill();
+            }
+        }
+    }
+}

-- 
2.43.0



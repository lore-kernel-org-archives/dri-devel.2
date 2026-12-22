Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 573D2606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 10:16:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DeglK1oM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C021810E428;
	Tue, 22 Dec 2026 10:16:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 63FEC10E428
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 10:16:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DA0F761333;
 Tue, 22 Dec 2026 10:16:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0875B1F000D9;
 Tue, 22 Dec 2026 10:16:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797934577;
 bh=euPeod+t54hGeeKMJyX9VjSqbB75A8jLBHEPhcHW4DQ=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=DeglK1oMD68RMS6hVS8ftd5XrABZJKzfGXM4w+aq/3UzSQPHFR5Sie1RhVSTGY9DC
 s3hHc/7OK5DWFkfyC6IrcyXDswEZjSK9ipzfYk0c+3KUjZU1enxbo+NfhD+Tlo4LEN
 6c/ehSgK/6+CEIKJTjQ6cyL6ST4Sppp2GUfPalcveD0UtkJuqGpdFIi+Ba+cqAmxHS
 BGFIbB5Z97AJB8i1gr5ewagsGAJ0bjhm40f1j1c1kpPyg93h3MnWNgxVRum/Iz7Q31
 r4HdY7ab7KBytSySrjAIMr7TuiGGhmAc1M05VDjhcAtKEKgOBojBbLWsS+Y3MqX5UX
 NdPTvKrf5St6A==
From: Philipp Stanner <phasta@kernel.org>
To: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>,
 =?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
 Danilo Krummrich <dakr@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>,
 =?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>,
 Matthew Brost <matthew.brost@intel.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, "Paul E. McKenney" <paulmck@kernel.org>,
 Frederic Weisbecker <frederic@kernel.org>,
 Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
 Joel Fernandes <joelagnelf@nvidia.com>,
 Josh Triplett <josh@joshtriplett.org>, Uladzislau Rezki <urezki@gmail.com>,
 Steven Rostedt <rostedt@goodmis.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Lai Jiangshan <jiangshanlai@gmail.com>, Zqiang <qiang.zhang@linux.dev>,
 Lyude Paul <lyude@redhat.com>,
 "Joel Fernandes (NVIDIA)" <joel@joelfernandes.org>,
 Boris Brezillon <boris.brezillon@collabora.com>
Cc: rust-for-linux@vger.kernel.org, linux-media@vger.kernel.org,
 dri-devel@lists.freedesktop.org, rcu@vger.kernel.org
Subject: [PATCH v4 1/9] rust: rcu: Add RcuState
Date: Tue, 22 Dec 2026 11:15:27 +0100
Message-ID: <20261222101534.620641-3-phasta@kernel.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261222101534.620641-2-phasta@kernel.org>
References: <20261222101534.620641-2-phasta@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently, Rust's RCU abstractions only provide a full
synchronize_rcu(). Many users, however, only want to wait for one grace
period if a specific grace period has not already passed.

Add RcuState, an object identifying a grace period, and implement a
method to conditionally synchronize for that grace period.

Signed-off-by: Philipp Stanner <phasta@kernel.org>
Suggested-by: Gary Guo <gary@garyguo.net>
Acked-by: Gary Guo <gary@garyguo.net>
---
 rust/helpers/rcu.c      |  5 +++++
 rust/kernel/sync/rcu.rs | 37 +++++++++++++++++++++++++++++++++++++
 2 files changed, 42 insertions(+)

diff --git a/rust/helpers/rcu.c b/rust/helpers/rcu.c
index 481274c05857..570ee76b7247 100644
--- a/rust/helpers/rcu.c
+++ b/rust/helpers/rcu.c
@@ -11,3 +11,8 @@ __rust_helper void rust_helper_rcu_read_unlock(void)
 {
 	rcu_read_unlock();
 }
+
+__rust_helper void rust_helper_cond_synchronize_rcu(unsigned long cookie)
+{
+	cond_synchronize_rcu(cookie);
+}
diff --git a/rust/kernel/sync/rcu.rs b/rust/kernel/sync/rcu.rs
index 0daa1ac87d81..ca1bd6e1d6db 100644
--- a/rust/kernel/sync/rcu.rs
+++ b/rust/kernel/sync/rcu.rs
@@ -86,3 +86,40 @@ pub fn synchronize_rcu() {
     // SAFETY: `synchronize_rcu()` is always safe to be called from process context.
     unsafe { bindings::synchronize_rcu() };
 }
+
+/// An RCU grace period snapshot.
+///
+/// Useful for waiting for said grace period if necessary. If you just drop this
+/// object, nothing happens.
+#[derive(Copy, Clone)]
+pub struct RcuState(usize);
+
+impl RcuState {
+    /// Create a new RcuState. It stores an identifier of the current grace
+    /// period so that you can later wait on it.
+    #[inline]
+    pub fn new() -> Self {
+        // SAFETY: `get_state_synchronize_rcu()` is always safe to be called.
+        let cookie: usize = unsafe { bindings::get_state_synchronize_rcu() };
+
+        Self(cookie)
+    }
+
+    /// Make sure that a full RCU grace period has passed since this RcuState
+    /// was created.
+    ///
+    /// Executes a [`synchronize_rcu()`] if that's not the case. Thus, you must
+    /// not call this in atomic context.
+    #[inline]
+    pub fn cond_synchronize(self) {
+        // SAFETY: This is the right cookie. The function runs in process context.
+        unsafe { bindings::cond_synchronize_rcu(self.0) };
+    }
+}
+
+impl Default for RcuState {
+    #[inline]
+    fn default() -> Self {
+        Self::new()
+    }
+}
-- 
2.56.0


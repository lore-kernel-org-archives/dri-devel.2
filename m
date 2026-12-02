Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3957606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:40:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TscUHgKW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 11AE2112132;
	Wed,  2 Dec 2026 11:40:13 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3BF6B10E183
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 11:40:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CD75044D4B;
 Wed,  2 Dec 2026 11:40:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1D501F000C1;
 Wed,  2 Dec 2026 11:39:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796211605;
 bh=VO+6gAJrOp59+MXrrq8Or1SjjZ3E7FM1oDCbJqbwEn4=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=TscUHgKWcblAV7uG5RDGh4uklKJKNZC85pcLs5TzeT75J76DkjA6MIX+zcL88OT34
 R6SLQhYhAA+qetRkkCNxeDtYShd4Dhe2npw6OOFirkzXUflzj/gZLGgpSmLURH/iW3
 rhYh870i6nyQBnY0W5DYl34rGFynn4sx3K7l/FzhkFcj1AtukuLTzSzrCYmFZUC1ux
 QiTMJjQr6rbjzt5peQ3Kc4THB4kPcNknBvdLDKjCbLrZODSZlr7kNSzkmnGQ+mL8uY
 zJFbOxxQKAzG6pMK7+/HpZO48Q9VCEZBbVNQAGjnmf/+XCuqvYACE4Q8fHSmfjbt5o
 AwIi0WZi236Kw==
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
 Boris Brezillon <boris.brezillon@collabora.com>,
 Yuvan Shen <yuvi.shen@outlook.com>
Cc: rust-for-linux@vger.kernel.org, linux-media@vger.kernel.org,
 dri-devel@lists.freedesktop.org, rcu@vger.kernel.org
Subject: [PATCH v3 1/9] rust: rcu: Add RcuState
Date: Wed,  2 Dec 2026 12:39:07 +0100
Message-ID: <20261202113914.1660411-3-phasta@kernel.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261202113914.1660411-2-phasta@kernel.org>
References: <20261202113914.1660411-2-phasta@kernel.org>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
---
 rust/helpers/rcu.c      |  5 +++++
 rust/kernel/sync/rcu.rs | 35 +++++++++++++++++++++++++++++++++++
 2 files changed, 40 insertions(+)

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
index 0daa1ac87d81..7cb5a7d31e57 100644
--- a/rust/kernel/sync/rcu.rs
+++ b/rust/kernel/sync/rcu.rs
@@ -86,3 +86,38 @@ pub fn synchronize_rcu() {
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
+    /// period so that you can later water on it.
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


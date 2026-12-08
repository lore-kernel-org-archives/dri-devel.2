Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93E62606A334
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 14:11:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rt2NgIG5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CF6FE10FAA4;
	Tue,  8 Dec 2026 14:11:28 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 596E610FAD0
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 14:11:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 444FA625FD;
 Tue,  8 Dec 2026 14:11:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A25E01F0092B;
 Tue,  8 Dec 2026 14:11:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796739081;
 bh=huRmKbvThL8XuifoWb2nvZIpPE7dBH14IfpdtBs2/bo=;
 h=From:Subject:Date:To:Cc;
 b=Rt2NgIG5a9jI/AguZKOQJCg2F9zvQISmdIEoo3diRtMhr+AvhbjgV8mlE6Lb41ga5
 2IOabhkeVwQhUY1FcsNoVVMzel3XaropjDC8JKuCs/Pn+yXtkjEUU4bjahTCkR084Z
 5PI5raUSWjf2otRRpTZGJ/a6K0PHHYnmAr1JRvZ7CvjJVqmWLbPNX//g+YmTcLdjn9
 MDgr+0kE8N6pTonto4mlmEfTrBWhIvtMzkZsKSAMS608l/pOf4C6zHQBFqTMziX1w8
 6Zl+eAim65gQTLPnSpHwDa9WrvPHvTdMFx4cjf9+D4u7hzTXQqWIQxTiDS1ZKUMhVH
 m3AMrwy3iF9Wg==
From: Andreas Hindborg <a.hindborg@kernel.org>
Subject: [PATCH v4 0/2] rust: impl_flags: add convenience functions
Date: Tue, 08 Dec 2026 15:10:55 +0100
Message-Id: <20261208-impl-flags-additions-v4-0-e4590231cbd4@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAO8PGGsC/33PTW7DIBAF4KtYrEvEjPlxvOo9qiwMBgfVxgk4q
 FXku5c6VZuqSpdvxHxvuJJko7eJtNWVRJt98nMogT9VxBy7MFjq+5IJMpQMQVA/nUbqxm5ItOt
 7v5T3ibKaM+eM7oTek7J6itb5t419OdxytOdL0ZfbkOguWWrmafJLW2W14zQaIPetbfXVifedP
 gQbqZGwV1yj0tC0uSafHUefljm+bz/JsJX8f3QGyqgUdWMapxsO5vnVxmDH3RyHTcz4o0j2SMG
 isB4VcnRcMv1Hqb8VgIdKXRShQRkGBjWIX8q6rh/QtwC+qQEAAA==
X-Change-ID: 20260215-impl-flags-additions-0340ffcba5b9
To: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, Andreas Hindborg <a.hindborg@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3296; i=a.hindborg@kernel.org; 
 h=from:subject:message-id;
 bh=gnz4vZs3nL5i1HT+dHk74rmkSmk5YSau2dj1YALzC54=; 
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrGA/w8aeY3heBPpLm9l69e3/NMLeA60LxXj5V3
 p/UWFCddcmJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCaxgP8AAKCRD6UCkIqsW9
 0OOQD/9ddYWgmTu7/RdzMAFcrrIgVbdf0C5zWMMXA85J5Y/6z8zhTfrHdfcYSfrAGvHH0vepSG9
 ksKQ82Xzi+SFGqFYoeNkQnBMLQWoG9Gp7KSAyppREjVX4RuGrPRF3S5UoaMN861OJCseuCgoawJ
 gaRAPxRA8sE5J29JETOHuUhySzEPGW0c8UGZ84Az0kirhEMPs1ssRyDO2Og26jZ+Eg69X1/ytGg
 bRZocXsBLRhHJvOCYKoFnpkzZLW5gBAosMlp9ORv2p6ibw/hgJut8dbuaR73/ZAvYro0Tv7+RkY
 wDKEySFsZgfSLk2/fMg13UI5jvqBjL1vfJad8rzwb2qGoaE61o86ENq1hyqnIzpyNCG5v3vLlxk
 tI+5MPFZSXTmsXxGIN3PVao2vcNLUCaEcbyGf6doofnnuW1WF1ZoypZxKY682BqZqOpArJir88S
 7/24IVID5pcewq50wIi3AbTDBmfNyuyCN9qUYvHtXiaUvqqJs/bMUhDvMLFREFFQJzCX82ZtSCU
 HUKPY0g0gHOsDn16S5bU+Li9IdL0BaI4jU9+osfQUKWxrW5XBL4UNOuCsEbTJcaXZ+kkxBxUxjN
 R/BT636BHGwIxzId4e9FcbzEqTQUnxlOVK9s1kb+3UbEDE0+br2750PFzzFIT/tgTQmBNT4EfAp
 NnK4hG5CzVGu0sA==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a few convenience functions that makes it easier to work with the
`impl_flags` module and C APIs.

These conversion functions are useful when assigning flags to C structs in
Rust abstractions:

  let mut lim = bindings::queue_limits::zeroed();

  if self.rotational {
      lim.features = Feature::Rotational.into();
  }

  if self.write_cache {
      lim.features |= Feature::WriteCache;
  }

Or when providing flags from C to Rust:

  impl<T: Operations> RequestInner<T> {
      pub fn flags(&self) -> Flags {
          // SAFETY: By C API contract and type invariant, `cmd_flags` is valid for read
          let flags = unsafe { (*self.0.get()).cmd_flags & !((1 << bindings::REQ_OP_BITS) - 1) };
          Flags::try_from(flags).expect("Request should have valid flags")
      }
  }

Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
Changes in v4:
- Return a dedicated error type, `UnknownFlags`, from the generated
  `TryFrom` implementation instead of `EINVAL` (Gary).
- Drop `#[doc(hidden)]` from the `impl_flags` module, so that
  `UnknownFlags` is documented.
- Link to v3: https://msgid.link/20261105-impl-flags-additions-v3-0-5b17c01c2b15@kernel.org

Changes in v3:
- Use `Self` instead of `$flags` in the `TryFrom` implementation (Miguel).
- Drop the hand-written `TryFrom<u32> for VmMapFlags` in
`drivers/gpu/drm/tyr`, which is equivalent to, and now conflicts with, the
implementation generated by the macro. Without this, tyr fails to build
with E0119.
- Expand the commit message of patch 2 with a before-and-after
  comparison of the `gen_disk` call site, the alternatives considered
  (`as` cast, explicit `From`, container temporary), and the trade-off
  of offering operators on the underlying type (Miguel, Gary).
- Use `pin_init::zeroed()` instead of `core::mem::zeroed()` in the
  patch 2 commit message example (Miguel).
- Rebase on v7.4-rc1 and on v3 of the `bits()` prerequisite patch.
- Link to v2: https://msgid.link/20260605-impl-flags-additions-v2-0-0d27242f460b@kernel.org

Changes in v2:
- Use an `as` cast instead of `core::mem::transmute` in
  `From<$flag> for $ty` (Miguel).
- Replace the `match` in `TryFrom::try_from` with an early-return
  `if` (Miguel)
- Construct the result directly instead of via `transmute` in `try_from`
  (Miguel).
- Use `Self` in the new conversion impls (Miguel).
- Mark `TryFrom::try_from` `#[inline]`.
- Extend the rustdoc example to demonstrate both new conversion
  impls (Miguel).
- Link to v1: https://msgid.link/20260215-impl-flags-additions-v1-0-6538c8fb841c@kernel.org

---
Andreas Hindborg (2):
      rust: impl_flags: add conversion functions
      rust: impl_flags: add bitwise operations with the underlying type

 drivers/gpu/drm/tyr/vm.rs | 13 --------
 rust/kernel/impl_flags.rs | 82 ++++++++++++++++++++++++++++++++++++++++++++++-
 rust/kernel/lib.rs        |  1 -
 3 files changed, 81 insertions(+), 15 deletions(-)
---
base-commit: bc71431221f5ba8bb33918399552636e059c2c45
change-id: 20260215-impl-flags-additions-0340ffcba5b9
prerequisite-change-id: 20260212-impl-flags-inner-c61974b27b18:v3
prerequisite-patch-id: 4f477e1886497d4ba3898867e2765c7324b62ba4

Best regards,
--  
Andreas Hindborg <a.hindborg@kernel.org>



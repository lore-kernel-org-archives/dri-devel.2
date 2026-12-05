Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFEE2606A32F
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 13:17:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=mpqYvmQB;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Srg42EWs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4A7B410E051;
	Sat,  5 Dec 2026 13:17:39 +0000 (UTC)
Received: from fhigh-b7-smtp.messagingengine.com
 (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 245ED10E051
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 13:17:27 +0000 (UTC)
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
 by mailfhigh.stl.internal (Postfix) with ESMTP id 557FA7A0166
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 08:17:27 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-03.internal (MEProxy); Sat, 05 Dec 2026 08:17:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jannau.net; h=cc
 :cc:content-transfer-encoding:content-type:content-type:date
 :date:from:from:in-reply-to:message-id:mime-version:reply-to
 :subject:subject:to:to; s=fm2; t=1796476646; x=1796563046; bh=kr
 DzC1bKPB/lYAY6AkwqvSPRq4bVBHx7hWo6EjcgVzI=; b=mpqYvmQBnKHGcC+yN6
 7A3h2yf9hdPsaogV/RoIQgRx8hSdG51KdUsQq5YAq2zfJVXovIRrxQfSm4PRm8zI
 nBQpL/tZqeWzjhYjEPxUjPgBRhn/79iLg5YYuRlw2W1lwQGkDo8gmm6tLhfP0J6p
 r+klRNT8mIMlgc+aEyMkS1ORU2JYvVYa0Go1AdzDi9TueMY0hz9YmsMCaDFHaJnN
 86z82tyKeOReb2Lp0eu9dsNHcOvjCwPUWf3gnccIcSXV07dnoUuUCZg9QVOk4kfP
 d8L6jnBzu7UBv5gRWCOfE5e8CnNoZKjawLaoP0ybBXYLOy4lGkQii6c97S1KevEr
 EIWQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:message-id:mime-version:reply-to:subject
 :subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm1; t=1796476646; x=1796563046; bh=krDzC1bKPB/lYAY6AkwqvSPRq4bV
 BHx7hWo6EjcgVzI=; b=Srg42EWsEcqfpzPHT1cW5xYtvwi0UvGuphEvLP9u0suj
 84zn9BMBqBsBxWLxHhf87IaQb9Kh3l9LsKdvSbJbsXX6K3tSck6urahHgke2wyHb
 2wty4KMXpmsO2SXHUK+s0vBTDwGc3qwOmmJ7bWmyR8Ax7wGfEDpot9Jsf6CqC+n5
 tpMV8bb5Atu6X8lvrF70H0TbP0uD+JmilkWG3RayyWLKtHOYsgctNwmNc45n2Ayw
 O0i6Np5MGGsD1IJ3ctD/yssjs8IAmvuFpArbiJph1m7mAe2bZ4YBPvEbJN8BbJgz
 EkQFzlkPQ9UHtzxlUkSF7NgtgQ5dtJE2DOFzlhkw2Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=jannau.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796476646; d=jannau.net; mf=PGpAamFubmF1Lm5ldD4=;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+;
 s=fm2:rsa-sha256:WvNUZryZpb2SdzZ3z0ZGBqAPILe3ZLnS1OYWzHFm8X/qGDH
 YkLNFyOsk8ormiXNV1srZmFvp6i+j1A1bndqTUVZzMsUOdUUxzgNAEV33sYgbB2z
 CEy4liFDc8UgLCfpIzp8/CwRX6XGcsa4h9hd0KkmOY+hx77qbQO+UgEdRsSAFg7j
 A/VWastFjCZm2H6FVQNZyC94wVoXoHJZwPZGTv6kTqc0LxwamzNAgNxWTjXU3BSD
 thRjIXY4DXhFWCW6JtciWeerlhSTa3i16zfVQrtKM6i53HJ9d6S3Fo1mk4viAX3T
 n/Ad5Nv4d3KRQZmYWu+xN6Cj85kdsJWcR7bm3DQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=10;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,message-id,mime-version,subject,to;
Message-Instance: m=1;
 h=sha256:gFcRgpaRzO42YpsZUceFuJVZ+/22i54+k/kCK1nwk3o=:ZMrEplcZQgEmqvkgP4S3CbJVbLA/HPBmYfSppgf3Kxw=;
X-ME-Sender: <xms:5Q4Ua6FMMiYOkFpyT_WQsTE2uI1Usy2n2b2DrSRYd7fNxgsqZZSxGQ>
 <xme:5Q4Ua_kS14iAQIXDp-heT1jFZiYTDEwWdpDzOYbgXYAHxPTTsgbKhLK-BOxB6WNTr
 N1vlgK-GDF6J5jHnLOL3s1ZFN9YXcAWXBfk9sDbjXiLuHaZkVyd8PQ>
X-ME-Received: <xmr:5Q4UaxGCEvQd7x-a4aakvKw2DNhQOpllHR3KA-3dNVQsYBBVIFs3YnpIjEysE1roC6B5M6mSvjRSVzTyYfalM3eJhSvi9jafGZqCag>
X-ME-Proxy-Cause: dmFkZTED63ALYb5qPYpgCS59nnsqGaMviMCIknb4Oll2zmQ+tbk6Q9wwGlS1QDsf1SrR9b
 TqVD0JJRbH6ETgmpi/mDlLu7mbUnaN9gmdEet6WQDo43SYL4bgPRmunC9YePnvD4AkuM/M
 8dZky88Ar8BIwb+EShlgnm5RJChWw8LaL481eGDpLp5Tdt0DjSwHg5BEHFJ+r6J6e/V76x
 joZ8J7BV4+0jjcL6QBt7/33zFMoTDYOW25KPlB8xdUHOAwj2PTQPZsDUOdW1fBdEhc1Vyp
 E/9YklTO0r+g8TCd2rwZPNTyjRldyyQkSXhzSzwmVJIYOGqpZVB64w9vFShA85/UstrxQ0
 2gMxkYVu0D1OxYf1JkS0f9Spj+LsMLqIqIdNqINBKhAuXMcSDCg6YDLtGNfreQ1+U0WiIE
 9JFRZwQP+TrqTfbKZlzzEH92R1ku0o3mbWrdBk/abb3/dbCoLLM9W83CIzYTW7sfAGE+KB
 fNr6I3flSXoj2/1Jjz6dUmTilX+WlnCZLjFEHDeARBWXRNWRf9OvKnwaZQFulNgOsj/MUX
 pyxIOzUe/UeAPu1Xy7zVKCIq87pK9ctRx2/lrQIg0pwzJn9SDDGOvG5M2w4kXnK2cc46rp
 ut0K3WODQRUV43rmHP9WvPclV66dCS0OMYF8NHL6dIxv4D23lK4oApNxgsqQ
X-ME-Proxy: <xmx:5Q4Uaywo-BWdoP7HbMh0sHaS0qhq3wKQF-oOOiHUA_zs6ukEjkZS3g>
 <xmx:5Q4Ua6btLoqxI2zJ6M7aiEE_OjJaj20MeA_xVPYudWRh9mh25_ugNg>
 <xmx:5Q4Ua9lv28WLgz6xc1nv3riwDI_KDpH7jxbB3RyUXO4Z2NboYuiWXA>
 <xmx:5Q4Ua3n62gKObWCvjwh3ZDHGrhQNo8CttsNVvAqHXBsWFIbQMIqkLw>
 <xmx:5g4Ua_SHHXKBFEcvyOY5o8HXKfqoffronKXEJ06f95FXxzh4bei_KRbi>
Feedback-ID: i47b949f6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 5 Dec 2026 08:17:23 -0500 (EST)
From: Janne Grunau <j@jannau.net>
Subject: [PATCH v4 0/5] Fix import of dma-buf buffers as DRM GEM shmem objects
Date: Sat, 05 Dec 2026 14:17:05 +0100
Message-Id: <20261205-rust-drm-gem-shmem-imported-sgt-v4-0-f6ccbdafbb76@jannau.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/43NTW7CMBBA4atYs86g8U9Sk1XvUXXhOJPElewg2
 0StUO5ewQYhFrB9i+9doHAOXKAXF8i8hRLWBL0wjQC/uDQzhhF6AYpUJ0l1mM+l4pgjzhyxLJE
 jhnhac+URy1zRtt440w6srIZGwCnzFH5vh6/vRsASSl3z3224yWt9394kEupukq3zTGaQnz8uJ
 Xc+JK5wxTd1B6Uyr0GFhEQ0fbij94Mdn0B9BxXp16BGQuudPmq2mhU9gPu+/wM3eV9ZcQEAAA=
 =
X-Change-ID: 20261026-rust-drm-gem-shmem-imported-sgt-85c4a45be283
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
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sami Tolvanen <samitolvanen@google.com>, Lyude Paul <lyude@redhat.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>
Cc: rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, nova-gpu@lists.linux.dev, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 Janne Grunau <j@jannau.net>, stable@vger.kernel.org, 
 Deborah Brouwer <deborah.brouwer@collabora.com>, 
 stable+noautosel@kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4280; i=j@jannau.net;
 s=yk2025; h=from:subject:message-id;
 bh=ZMrEplcZQgEmqvkgP4S3CbJVbLA/HPBmYfSppgf3Kxw=;
 b=owGbwMvMwCW2UNrmdq9+ahrjabUkhmwRvgdh6555P2/lX2noNfn6t9tCC6Sr9HfsF5D2awt3F
 ow6fk6lo5SFQYyLQVZMkSVJ+2UHw+oaxZjaB2Ewc1iZQIYwcHEKwEQmfGFkeMZz4vGPB7fC95yt
 zW95eD7qXIQsc0Bzz2NLjz2LVefcmMXIcGfDXeaKnqNPdBNfhK5nrX2ddaFP8uaquetXR1xTO3I
 mnAEA
X-Developer-Key: i=j@jannau.net; a=openpgp;
 fpr=8B336A6BE4E5695E89B8532B81E806F586338419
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hej,

this series is triggered by the discussion of gem/shmem.rs SGTableMap
issues in [1] which has an additional issue with imported objects.
Imported objects are supported since GEM shmem's AllocOps use
drm_gem_shmem_prime_import_sg_table() as gem_prime_import_sg_table which
sets the same function pointer field in struct drm_driver.

The code is broken in two ways. SGTableMap::drop() calls
__drm_gem_shmem_free_sgt_locked() uncondiftionally which it must not do
for imported objects as the object does not own `sgt`.
The second issue is that the imported object is allocated by
__drm_gem_shmem_create() with sizeof(struct drm_gem_shmem_object) as
size instead of the size of Rust's Object<T>.

The first issue is fixed in the Asahi downstream driver together with a
drm_gem_is_imported() wrapper change taken from the Tyr downstream
driver.
The second issue is fixed by avoiding to allocate Rust GEM objects
from C. In addition to size issue v1 addressed Rust gem objects may
contain fields with non-trivial `Drop` implementations. Those fields
won't be destroyed in error paths in C code which "destroys" the objects
with `kfree(obj)`. Solve this by re-implementing
gem_prime_import_sg_table() in Rust.
The same issues apply to drm_gem_shmem_dumb_create(). As Asahi and Tyr
as render only devices do not use the `dumb_create` callback just drop
it. When a future driver uses the callback drm_gem_shmem_dumb_create()
needs to be re-implemented in Rust as well.

The series is tested in the Asahi downstream driver. As the prime import
code path is unused in-tree I marked the fixes as not suitable for stable
backports. The known downstream users of the code are aware of the
issues and carry fixes downstream. I don't expect new Rust DRM drivers
to be based on (old) stable trees.

Link: https://lore.kernel.org/rust-for-linux/20261019-rust-shmem-fixes-v1-1-3f7f6de5b5e7@google.com/ [1]
Signed-off-by: Janne Grunau <j@jannau.net>
---
Changes in v4:
- Update shmem documentation as proposed by Alice
- reordered commits so that the documentation update folded into the "Do
  not free SG table of imported objects" change preceedes the
  prime_import_sg_table() implementation
- use "`private` parameter" in commit message as suggested by Daniel
- imported Alice's and Daniel's Reviewed-by tags
- rebased onto drm-rustr-next commit ab51a68d2c0e ("drm/tyr: vm: check
  the remaining length in pt_unmap()") to avoid resolve in
  SGTableMap<T>::new() documentation
- Link to v3: https://lore.kernel.org/r/20261203-rust-drm-gem-shmem-imported-sgt-v3-0-8ca393e83e20@jannau.net

Changes in v3:
- Bind AllocImpl's Driver to Self
- Import Alice's Reviewed-by and Deborah's Tested-by:
- Link to v2: https://lore.kernel.org/r/20261124-rust-drm-gem-shmem-imported-sgt-v2-0-000f7a9ccb8d@jannau.net

Changes in v2:
- Switch to Rust gem_prime_import_sg_table() implementation
- Drop unsound drm_gem_shmem_dumb_create() as well
- Add `#[inline] annotation to BaseObject::is_imported()
- Drop typoed mail address from To:
- Added Alice's Reviewed-by tags
- Link to v1: https://lore.kernel.org/r/20261026-rust-drm-gem-shmem-imported-sgt-v1-0-36f15ace04b1@jannau.net

---
Janne Grunau (4):
      rust: drm: gem: shmem: Do not use drm_gem_shmem_dumb_create()
      rust: drm: gem: shmem: Do not free SG table of imported objects
      drm/gem/shmem: Initialize private objects via drm_gem_shmem_init() too
      rust: drm: gem: shmem: Implement prime_import_sg_table callback

Sami Tolvanen (1):
      rust: drm: gem: add an is_imported() accessor

 drivers/gpu/drm/drm_gem_shmem_helper.c |  34 +++++-----
 drivers/gpu/drm/nova/gem.rs            |   4 ++
 drivers/gpu/drm/tyr/gem.rs             |   4 ++
 include/drm/drm_gem_shmem_helper.h     |   3 +-
 rust/helpers/drm.c                     |   6 ++
 rust/kernel/drm/driver.rs              |   2 +-
 rust/kernel/drm/gem/mod.rs             |  17 +++++
 rust/kernel/drm/gem/shmem.rs           | 116 +++++++++++++++++++++++++++++----
 8 files changed, 152 insertions(+), 34 deletions(-)
---
base-commit: ab51a68d2c0e39c3df01d48e5c19aefc2ae6b50a
change-id: 20261026-rust-drm-gem-shmem-imported-sgt-85c4a45be283

Best regards,
-- 
Janne Grunau <j@jannau.net>


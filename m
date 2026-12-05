Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19191606A330
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 15:16:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JMAOXWpA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6F6A910E0BE;
	Sat,  5 Dec 2026 15:16:23 +0000 (UTC)
Received: from mta1.migadu.com (out-178.mta1.migadu.com [95.215.58.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6D27910E8B4
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 15:16:17 +0000 (UTC)
X-Envelope-To: dri-devel@lists.freedesktop.org
DKIM-Signature: a=rsa-sha256; bh=zqjelodzrvDRvU+DLRFHeSBq1EsWJv2prZ5PQrXS5pc=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796483775; v=1; x=1797088575;
 b=JMAOXWpAbyc4H5rlwHkRXk2q+KZry9VavrVtVp3/1IMIYtWv8OhQvsWQNMck3rALpO4pD7Uo
 WkfwzBmldxfrY4NKLM9sFcr3aj9hpkPBBeVkmK3JzyXGf/JJvgCabd1O1sxNo3hHm8QKPOxk1WE
 l9w+PRnHuzsl7K04xDOqFmao=
X-Envelope-To: dri-devel@lists.freedesktop.org
Received: by smtp.migadu.com with ESMTPS id e726e42cd1ef8c6c;
 Sat, 05 Dec 2026 15:16:15 +0000
X-Mizu-Trace-ID: e726e42cd1ef8c6c
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Subject: [PATCH v4 0/3] udmabuf: speed up mmap() of huge page backed
 buffers
Date: Sat, 05 Dec 2026 10:16:06 -0500
Message-Id: <20261205-feat-udmabuf-huge-pfnmap-v4-0-c1e1a1d22e27@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIALYqFGsC/33PSwrCMBAG4KtI1kaSSWxSV95DXKR52IB90DahU
 np304JYBLv8h5lvZibU287bHl0OE+ps9L1v6hT48YB0qeqHxd6kjIBARilQ7KwacDCVKoLDZUg
 Nrasr1WIGZwkCDBHCojTedtb5caVv95RL3w9N91o3RbpUPyj8RyPFBBtdKCllzomG69PXYTwZG
 9GCRthCbAeCBKUTuZOEOs2yX4h9ISA7b0aWIMq51kJx6Ui+heZ5fgMeZjtJUgEAAA==
To: Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Shuah Khan <shuah@kernel.org>
Cc: =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 "T.J. Mercier" <tjmercier@google.com>, Philip Yang <Philip.Yang@amd.com>, 
 linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linaro-mm-sig@lists.linaro.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>, 
 Natalie Vock <nat@pixelcluster.dev>
X-Mailer: b4 0.13.0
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QEMU and crosvm export virtio-gpu blob resources from guest memory as
udmabufs, which the host renderer and display mmap(). The guest memory is
often backed by 2 MiB huge pages, yet udmabuf maps it 4 KiB at a time:
mapping and touching a 4 GiB buffer inserts a million PTEs and takes over
200 ms.

Patch 1 has mmap() of a dma-buf align large mappings to PMD boundaries,
which any exporter mapping contiguous memory with PMDs needs, such as the
proposed VFIO dma-buf mmap() [1]. Patch 2 maps the huge page backed
ranges of a udmabuf with PMDs, which cuts the time to map and touch it
by 93% for hugetlb and shmem THP backed buffers and adds under 1 ms
per GiB for 4 KiB backed ones. It depends on Lorenzo's series in mm/core
[2]. Patch 3 adds selftests.

[1] https://lore.kernel.org/r/20260527102319.100128-1-mattev@meta.com
[2] https://lore.kernel.org/r/20261117-huge-pfnmap-fault-races-v2-0-276007e73bcb@kernel.org

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
V3 -> V4:
- 2/3: Bound the pre-fault range with PMD_SIZE rather than
  pmd_addr_end(), which doesn't clamp it when the PMD is folded
  (Sashiko review).
- 2/3: Guard the PMD code with CONFIG_ARCH_SUPPORTS_PMD_PFNMAP and use
  linear_page_index() (T.J. Mercier).
- 3/3: Add Reviewed-by (T.J. Mercier).

V2 -> V3:
- 1/3: Add Reviewed-by (T.J. Mercier).
- 2/3: Pre-fault only the PMD-sized range of the fault in all cases and
  drop the THP check before it (T.J. Mercier).
- 2/3: Say in the commit message that it depends on Lorenzo's series and
  that 4 KiB backed buffers now take a fault per PMD-sized range, with
  numbers for them under PR_SET_THP_DISABLE (T.J. Mercier).
- 2/3: Comment that the THP sysfs settings don't apply to the mapping
  (T.J. Mercier).
- 3/3: Size the buffer from hpage_pmd_size and Hugepagesize, use 8 huge
  pages, and test a buffer at a one page offset and a fault next to a
  PMD after THP was disabled (T.J. Mercier).

V1 -> V2:
- 1/3: Add Reviewed-by (Christian König).
- 2/3: Pre-fault only the faulting PMD range when the VMA can't have
  PMDs, so that disabling THP after a PMD was mapped no longer has
  vmf_insert_pfn() walk into that PMD (Sashiko review).
- 3/3: Give each huge page its own data pattern, skip the alignment
  check for 32-bit tasks and read the inherited mapping in the forked
  child (Sashiko review).

v3: https://lore.kernel.org/r/20261201-feat-udmabuf-huge-pfnmap-v3-0-144cc7a48f09@linux.dev
v2: https://lore.kernel.org/r/20261123-feat-udmabuf-huge-pfnmap-v2-0-3254f801fc36@linux.dev
v1: https://lore.kernel.org/r/20261122-feat-udmabuf-huge-pfnmap-v1-0-dcba888940c2@linux.dev

---
Qiliang Yuan (3):
      dma-buf: align large mappings to PMD boundaries
      udmabuf: map huge page backed ranges with PMDs
      selftests/udmabuf: test mapping a huge page backed udmabuf

 drivers/dma-buf/dma-buf.c                         |   1 +
 drivers/dma-buf/udmabuf.c                         |  71 ++++++++-
 tools/testing/selftests/drivers/dma-buf/udmabuf.c | 171 +++++++++++++++++++++-
 3 files changed, 237 insertions(+), 6 deletions(-)
---
base-commit: 28f286b0dfa9610d4ee2447415e964e8bc603056
change-id: 20261121-feat-udmabuf-huge-pfnmap-3258272d077e

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>


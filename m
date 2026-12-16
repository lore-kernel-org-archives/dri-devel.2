Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F03C7606A336
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 20:48:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B6WMBkoK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 47D1C112C2D;
	Wed, 16 Dec 2026 20:48:54 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7BF05112C2D
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 20:48:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EEEDA60612;
 Wed, 16 Dec 2026 20:48:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A929A1F00936;
 Wed, 16 Dec 2026 20:48:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797454127;
 bh=8lfmtfdftO3N87Ntoph46o3NZnDMJKc8H3NIHXU43FU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=B6WMBkoKedLDL3xBaOAhrDk/BT3xeeWlbrxB+uBWplEjCU52A7KefaqcoGdbDXc9F
 E/cg4ddjKubBuKLwDvlFh/igoZmkiUO3gk+UsMvWWM/Ry37UzKWNdyD730HS2EuAtG
 5h5DitG34DB1T4I/ZOB9Rv+t3ulioCUQ0eXwBmOAoG71HUScVZH3yTuK9TWE+QYU8l
 MTYRWZ9lk1L4EvEm5WPWBoeiTbjq9VDlKtE+QWCSZjGIWRL2dtuDTiaJjMImjpaCq/
 CuBY0gt3ZZVz9PeDaGVrWlktPjk8MlWl27uKmWYMWp3tKCkEWzEQtVi5+dUXhDyE3A
 rdCc0iCGzptHg==
From: Danilo Krummrich <dakr@kernel.org>
To: Simon Song <xinmengs@nvidia.com>
Cc: dakr@kernel.org, acourbot@nvidia.com, kvm@vger.kernel.org,
 rust-for-linux@vger.kernel.org, nova-gpu@lists.linux.dev,
 linux-pci@vger.kernel.org, alex@shazbot.org, jgg@nvidia.com,
 yishaih@nvidia.com, skolothumtho@nvidia.com, kevin.tian@intel.com,
 airlied@gmail.com, simona@ffwll.ch, ojeda@kernel.org,
 alex.gaynor@gmail.com, boqun.feng@gmail.com, gary@garyguo.net,
 bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org,
 aliceryhl@google.com, tmgross@umich.edu, jhubbard@nvidia.com,
 ecourtney@nvidia.com, cjia@nvidia.com, smitra@nvidia.com, kjaju@nvidia.com,
 alkumar@nvidia.com, ankita@nvidia.com, aniketa@nvidia.com,
 kwankhede@nvidia.com, targupta@nvidia.com, linux-kernel@vger.kernel.org,
 zhiwang@kernel.org, zhiw@nvidia.com, boqun@kernel.org,
 daniel.almeida@collabora.com, tamird@kernel.org, work@onurozkan.dev,
 jgg@ziepe.ca, bhelgaas@google.com, kwilczynski@kernel.org,
 dri-devel@lists.freedesktop.org, peter@colberg.org,
 "Liam R . Howlett" <liam@infradead.org>, linux-mm@kvack.org,
 Lorenzo Stoakes <ljs@kernel.org>
Subject: Re: (subset) [PATCH v7 0/8] Rust VFIO PCI support
Date: Wed, 16 Dec 2026 21:48:29 +0100
Message-ID: <20261216204829.3478065-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215012447.2730289-1-xinmengs@nvidia.com>
References: <20261215012447.2730289-1-xinmengs@nvidia.com>
X-Patch-Reply: applied
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 17:24:35 -0800, Simon Song wrote:
> [PATCH v7 0/8] Rust VFIO PCI support

Applied, thanks!

  Branch: driver-core-testing
  Tree:   git://git.kernel.org/pub/scm/linux/kernel/git/driver-core/driver-core.git

[1/8] rust: uaccess: support bounded forward buffer traversal
      commit: 46e8a25b00d0
[2/8] rust: vfio: add common VFIO device handling
      commit: 69f9d34f1a01
[3/8] rust: mm: add VmaRef::size() and VmaRef::pgoff()
      commit: 2bc4d09e9618
[4/8] rust: pci: add a conversion from pci_ers_result_t to ErsResult
      commit: 812ce4039cda
[5/8] rust: pci: add checks on the driver bound to a device
      commit: 497d9fdd1111
[6/8] rust: vfio: add PCI variant driver abstractions
      commit: d7144d6ba5ce

The patches will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patches are in the driver-core-testing branch and will be promoted to
driver-core-next after validation.

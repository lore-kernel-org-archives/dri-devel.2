Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 903CA606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:37:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kKoFV+C0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0048610E423;
	Tue, 29 Dec 2026 11:37:44 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EE38F10EE20
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 11:37:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D63D1600F7;
 Tue, 29 Dec 2026 11:37:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 298701F000D9;
 Tue, 29 Dec 2026 11:37:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798544257;
 bh=cxTGGq4Ul2cJArAV9jZYApqr2824v46b0lSxv69zD0w=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=kKoFV+C0/S48NcX9lWsURuISN95x8UhMVjNjWL8qijq1IAFn6ximSrcah/9zclTU5
 oMM3tSTklI6Y8MT/zBZIvGKxCOtBDlOm0XBaNx1qy9mPSIZgtbK9qWv5dpdw4qpemy
 Atx7JJ10GDVueG72ri4AYTZjL2kd/6d/87J2SZbplUcLVERUopg/NjObybtcO/nxFj
 3L+i7mXNSz9HYWr5g7CqSEDzpH6lA14LyVV7a7IvLWmHWHomIMQAA2369uzyyKNV3E
 BbAxYU+gcHoexIRKUUGtdcwxjaW599QLktZ3K0c24KiyJj4z/rnRIP1zCUuZN8wRjQ
 7+YN5FtFwMIxA==
Date: Tue, 29 Dec 2026 11:37:35 +0000
From: Harry Yoo <harry@kernel.org>
To: Matt Fleming <matt@readmodwrite.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Marco Elver <elver@google.com>, Alexander Potapenko <glider@google.com>, 
 Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
 Oscar Salvador <osalvador@suse.de>, Vlastimil Babka <vbabka@kernel.org>,
 Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>,
 Catalin Marinas <catalin.marinas@arm.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Jani Nikula <jani.nikula@intel.com>, 
 Jan Kiszka <jan.kiszka@siemens.com>, Kieran Bingham <kbingham@kernel.org>, 
 Omar Sandoval <osandov@osandov.com>, Caleb Kan <calebkan1106@gmail.com>,
 linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, kasan-dev@googlegroups.com,
 dri-devel@lists.freedesktop.org, kernel-team@cloudflare.com
Subject: Re: [PATCH v5 05/10] mm/slub: use stack_depot_fetch_into() for owner
 tracking
Message-ID: <azObWr8sUOGGmieJ@kernel.org>
References: <20261207133807.3175503-1-matt@readmodwrite.com>
 <20261207133807.3175503-6-matt@readmodwrite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207133807.3175503-6-matt@readmodwrite.com>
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 01:38:02PM +0000, Matt Fleming wrote:
> From: Caleb Kan <ckan@cloudflare.com>
> 
> SLUB owner tracking stores allocation and free stacks as persistent stack
> depot handles. Compressed frames must be decompressed before use, so
> __kmem_obj_info() and the alloc_traces and free_traces debugfs files
> cannot use stack_depot_fetch().
> 
> Use stack_depot_fetch_into() with TRACK_ADDRS_COUNT-sized local arrays.
> This matches the save-side limit. Keep the existing KS_ADDRS_COUNT copy
> limit and debugfs formatting unchanged. Continue
> to copy or print no frames when the fetch returns zero.
> 
> Signed-off-by: Caleb Kan <ckan@cloudflare.com>
> [mfleming: reworded for compressed frames]
> Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
> ---

Acked-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon

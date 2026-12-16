Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45D01606A321
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 14:02:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vxIopIov
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9985D10E995;
	Wed, 16 Dec 2026 14:02:20 +0000 (UTC)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by gabe.freedesktop.org (Postfix) with ESMTP id 9C0A3112933
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 14:02:14 +0000 (UTC)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 69B68143D;
 Wed, 16 Dec 2026 06:02:11 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id EF3A73F632;
 Wed, 16 Dec 2026 06:02:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1797429734; bh=1sPqOeeHJdKjRJIBnql+TsyhZiYUv0ifEGBiCvt+6qg=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=vxIopIovLnRym9FNv7tJqLNyswdh90qTxV3c/81lLqyW7+6XOGOutFyHArV5r6snu
 vZpxm3ooGV+5J+qvVSDy1UQ+KyHBQYQMjNxkA3lg+LN5RR9EAGOKEsXFg2Ny7QBNUn
 m4PSp2Aebj07YF6IDKgZSGF8v3FNnq86hFhzWl1s=
Date: Wed, 16 Dec 2026 14:02:07 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Matt Fleming <matt@readmodwrite.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Marco Elver <elver@google.com>,
 Alexander Potapenko <glider@google.com>,
 Andrey Konovalov <andreyknvl@gmail.com>,
 Dmitry Vyukov <dvyukov@google.com>, Oscar Salvador <osalvador@suse.de>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
 David Rientjes <rientjes@google.com>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jani Nikula <jani.nikula@intel.com>, Jan Kiszka <jan.kiszka@siemens.com>,
 Kieran Bingham <kbingham@kernel.org>, Omar Sandoval <osandov@osandov.com>,
 Caleb Kan <calebkan1106@gmail.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, kasan-dev@googlegroups.com,
 dri-devel@lists.freedesktop.org, kernel-team@cloudflare.com
Subject: Re: [PATCH v5 03/10] mm/kmemleak: use stack_depot_fetch_into() for
 leak reports
Message-ID: <ayKZ35aH47yp9X5J@arm.com>
References: <20261207133807.3175503-1-matt@readmodwrite.com>
 <20261207133807.3175503-4-matt@readmodwrite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207133807.3175503-4-matt@readmodwrite.com>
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 01:38:00PM +0000, Matt Fleming wrote:
> From: Caleb Kan <ckan@cloudflare.com>
> 
> kmemleak stores allocation backtraces as persistent stack depot handles.
> With compressed frames, stack_depot_fetch() cannot return a pointer
> to unsigned long stack-record entries, so leak reports would omit the
> saved backtrace.
> 
> Use stack_depot_fetch_into() with a MAX_TRACE-sized local array before
> formatting the report. MAX_TRACE matches the save-side limit, so every
> valid kmemleak trace fits without truncation. Preserve frame order and the
> existing report format.
> 
> Signed-off-by: Caleb Kan <ckan@cloudflare.com>
> [mfleming: reworded for compressed frames]
> Signed-off-by: Matt Fleming <mfleming@cloudflare.com>

Acked-by: Catalin Marinas <catalin.marinas@arm.com>

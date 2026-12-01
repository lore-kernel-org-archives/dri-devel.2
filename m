Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28E26606A32F
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 04:56:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QaWmemhI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8D86810E461;
	Tue,  1 Dec 2026 04:56:03 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8AFF410E461
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 04:55:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796100957;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=oxeQ7ppGYBKjK5meXlEqKGqekI9iSYV6fmFE9Pb4Uvo=;
 b=QaWmemhI94kQ+9K01BzFKtBxkGV4rg5HKWvDb70+EterTZyfhGqQoaD9Vn9Fn2SHexsFAX
 GtOO/aHwaAt6oov/5+Xr3xntJ8bHfpMu64D2uxdhffKtGtgi5vmIVuy+PyikzAsueKkGkW
 +5UcWFeftk0oQCPrR3VqjkVmS62KCgw=
X-MC-Rep: binary re single
Received: from mail-lf1-f70.google.com (mail-lf1-f70.google.com
 [209.85.167.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-673-1n5jmLIFN-CyFixtgdEhIA-1; Tue, 1 Dec 2026 04:55:54 +0000
X-MC-Unique: 1n5jmLIFN-CyFixtgdEhIA-1
X-Mimecast-MFC-AGG-ID: 1n5jmLIFN-CyFixtgdEhIA_1796100953
Received: by mail-lf1-f70.google.com with SMTP id
 2adb3069b0e04-5c3556f1470so896116e87.2
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 20:55:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796100953; x=1796705753;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oxeQ7ppGYBKjK5meXlEqKGqekI9iSYV6fmFE9Pb4Uvo=;
 b=gSq+ugESSSmTuNFEbz2Zdc3tR8B477622W7665FHBTEYf4Iv2QRa9F2bEOW5tETn4Q
 z/xu/gpXYHvEQYSv/lGpMESUyIsGXv5eklU8aPJMrNg19QlYUVG5KAM/twHfB6rZWcA2
 O8I6W51zJBY98gvyxrIVZKTj+4VlToD9skFMweYm2oqG4O2DBzFxWiLvn1VPxeL8Pk4W
 aWSWEMeukTwJhLH/G7Fy1EfgxnTa1Lmbvg4aBdEVnkxfAMvyip/a+xcP/Dp+Sqljjz/x
 W1um687EbAnG/EeWnVHf07QJ0mqVFLPPxopHAGtVEhLCE6AikgMSnpRXySqXFknL8Xw8
 keVA==
X-Gm-Message-State: APuU4Z9jPqwpZlHDPPy4kDakhHJ/8rh+MO21u0SjQMioCERM/bya7koF
 3WAZwjcqwSuIGyD5q5RuJGs+BHJmeEvLsZM7Lbg8sBiW2QQFx4crwaoDeVrZK2X5r4Hw6xUFIm1
 7jJiFXv0c5Yk5bvaBHxxShcnHJBuCeYJYclq2wPQJ56JDUDrSL0NAsspzCn17dsrdVy+t
X-Gm-Gg: AZFdTZc9vt2+iBPMB/MYRD9IN7rsCsM2DfxHP+cfGwN+EJmSFjgDzMU5hJZXQ29CX1O
 6aXVivzJOGbhE+j8BCY5eSrT27mLTLH/y6Fl7tFm/R50nMC8u+uwrB4huFOaumkMpJlNY3w80gt
 7U8MT1k318LmjEbRbkBe7tEy3vwCM3xYQp/aYEylwaRKf3YxoGdttFdc6ulGMNHmLixKtfM3SnK
 9IHZidtmOGTWlhnfra5vHRtxiEU2P+5gnqTIgBI1r83hkgzRAz/ZY0ezm/Zri6+K0X58K8m/MEM
 6J8moO7PBBLPtcadyPt+KqqlseSwOhXiBygVyq+m7ZF3hfrwTQycQ4MfaIy3e64DzMh6eg7RSAd
 jlYHYUBKA0nqSq8o0gF1VO0SraEVEKO2aGItPlQ2EerG+Ms3sPK9vBQ5wLlMweEM1DcKUlA==
X-Received: by 2002:a05:6512:2352:b0:5c3:239d:57aa with SMTP id
 2adb3069b0e04-5c3239d5e4dmr7839438e87.37.1796100953280; 
 Mon, 30 Nov 2026 20:55:53 -0800 (PST)
X-Received: by 2002:a05:6512:2352:b0:5c3:239d:57aa with SMTP id
 2adb3069b0e04-5c3239d5e4dmr7839411e87.37.1796100952807; 
 Mon, 30 Nov 2026 20:55:52 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bd0563casm8668638e87.67.2026.11.30.20.55.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 20:55:52 -0800 (PST)
From: mpenttil@redhat.com
To: linux-mm@kvack.org
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 =?UTF-8?q?Mika=20Penttil=C3=A4?= <mpenttil@redhat.com>,
 David Hildenbrand <david@kernel.org>, Jason Gunthorpe <jgg@nvidia.com>,
 Leon Romanovsky <leonro@nvidia.com>, Alistair Popple <apopple@nvidia.com>,
 Balbir Singh <balbirs@nvidia.com>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Lyude Paul <lyude@redhat.com>,
 Danilo Krummrich <dakr@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <shuah@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>,
 Vlastimil Babka <vbabka@suse.cz>, Suren Baghdasaryan <surenb@google.com>
Subject: [PATCH v18 01/14] mm/Kconfig: changes for migrate on fault for device
 pages
Date: Tue,  1 Dec 2026 06:55:18 +0200
Message-ID: <20261201045531.3622535-2-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201045531.3622535-1-mpenttil@redhat.com>
References: <20261201045531.3622535-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: yzANeWBjEy5NMXJCa8C2BA6Flggk39ob_TvN1sqr_fo_1796100953
X-Mimecast-Originator: redhat.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mika Penttilä <mpenttil@redhat.com>

HMM depends on MMU notifiers. With the unified HMM/migrate_device
page table walk migrate_device needs HMM enabled.
Enable them explicitly to avoid breaking random configs.

Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@suse.cz>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Acked-by: Balbir Singh <balbirs@nvidia.com>
---
 mm/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/Kconfig b/mm/Kconfig
index afff1b25b543..6fa03655b575 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -682,6 +682,7 @@ config MIGRATION
 
 config DEVICE_MIGRATION
 	def_bool MIGRATION && ZONE_DEVICE
+	select HMM_MIRROR
 
 config ARCH_ENABLE_HUGEPAGE_MIGRATION
 	bool
-- 
2.55.0


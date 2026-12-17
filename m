Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0072606A321
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 04:43:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BaWgQwCI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DC3D110F8A4;
	Thu, 17 Dec 2026 04:43:25 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0961110F5B7
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 04:43:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797482590;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=b6uBFBemsr8NwIgNefHF9YTNTwqMWfb4/QIoNaXgdAc=;
 b=BaWgQwCISM2qp4STtbdyw3wmhy1+QWoI2P+YFkv5u7Y/hG8SoaoZI2WNXxA6I8Mmec58M9
 3c8wyivC8qukO9mYRt8bxBUXr0pT76H90CzUYZIOjn4cCBRV3cuVIF1kfvXEjO87PltWyI
 LvxqhaJMMuIYntg88nkM2Z0vUT+FH/c=
Received: from mail-lf1-f72.google.com (mail-lf1-f72.google.com
 [209.85.167.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-547-gyKrZwArMVmfUoY7fNa5ag-1; Thu, 17 Dec 2026 04:43:08 +0000
X-MC-Unique: gyKrZwArMVmfUoY7fNa5ag-1
X-Mimecast-MFC-AGG-ID: gyKrZwArMVmfUoY7fNa5ag_1797482587
Received: by mail-lf1-f72.google.com with SMTP id
 2adb3069b0e04-5c3a3eeb9daso117598e87.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 20:43:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797482587; x=1798087387;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=b6uBFBemsr8NwIgNefHF9YTNTwqMWfb4/QIoNaXgdAc=;
 b=H2Bp6sRkTG2L0MWI4VEOT/qmCF+Ce89Q2wF5GC05bKgqo/vjOj/vnWKhkVETqQKR9z
 BfIRD+nQ5pFFZlEyAWXq6ra8wZdjcnSt+dHRPS5LJjIxtTZFh8RCV7M7+KrEBAVO7Onj
 +k1B2x7vi7noQKp6dBvZA0yfETjXnJL59kSq/VYZdKdnNZRP1dfFekefpomZnwSfGgMU
 o+MgWAQqOALJRgNnD17P+grA54k1ICWBX9E+/0M8xmqte513WtrYYk86JtFtzL+emGSs
 kMDS2wnDED1BDQlY/gjvHgYMJ1emp1rv34qtvtqsTsUhUbrJtJB7HcZdV6nyCNtsYzfc
 4N0w==
X-Gm-Message-State: AB4q+uE1Xf0n5t25oB0PxElTN0AuswC9tcK3lcgwgU2kBI0l9ITxnY3y
 puFH39pJPxpJXZmQiTe0kOwrORxFvuShsFJQISEqwHfIm3ceUMW7Xzd92hxvW5NkkXDh3W7m3t+
 95pd25BtfaHV3j/F5rHorUrFUDA3+o6AaNeSEZxIGoWG91sPkYSs8ukYEwZ4s6f/Gj4aq
X-Gm-Gg: AZFdTZciQvq49kCAm0b8/l5YAQbBp0t3iHm+RShAP0t7Z+XW2peFAWdqJFebkafXwJ3
 OtaCb16fZnrQNF2ClZ6A7JMwDhD+bA6wg9iXTZ3Cd0fuZTls33koQ6Ut3wLnEyxyGHYWQkyutC5
 l8W7P0s6ePC4cQqRpqUDj76ds3SVejHOkxxwGkITlb0qnZxL0Iys4nH4mfvRuTBMC5Ujgnbq5op
 QnhdTYDDmoXmGZegp5ttoQK84b+EFC47hLfFn7B1PUmEaUjzmQ2pyiKlacojmc9wiyN4nIbZO3r
 CIazSVZGi/rdllDtji8lT1AIDb7byTmqKML4Dt4oYX4EbQXCBAZAizAIAivG71GSHs48/4N2he9
 bNoF2TLS7BdNX7QD5NmOUYFYG21YGAnbVhD/6cPLTSP50QbqWszlb7MgxIIV2caNEiqVEVxCkne
 pvRPfG
X-Received: by 2002:a05:6512:2308:b0:5be:536e:cfbc with SMTP id
 2adb3069b0e04-5c55aee98c6mr166041e87.17.1797482587005; 
 Wed, 16 Dec 2026 20:43:07 -0800 (PST)
X-Received: by 2002:a05:6512:2308:b0:5be:536e:cfbc with SMTP id
 2adb3069b0e04-5c55aee98c6mr166031e87.17.1797482586543; 
 Wed, 16 Dec 2026 20:43:06 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.43.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 20:43:05 -0800 (PST)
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
 Shuah Khan <shuah@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: [PATCH v19 10/19] lib/test_hmm: don't invalidate the page past the
 end of the range
Date: Thu, 17 Dec 2026 06:41:59 +0200
Message-ID: <20261217044208.3464597-11-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: AFP4HIHgLL7fAdYs-Wz3juy_RMeEPDeK3FXuih9siV0_1797482587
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mika Penttilä <mpenttil@redhat.com>

The last index of xa_for_each_range() is inclusive, so
dmirror_do_update() erases the entry of the page at range->end too,
which is outside the invalidated range. The device then faults that
page again; for a device private page that is still mapped only by the
device, nothing maps it again and a later read of it fails with
-ENOENT.

Stop at the last page of the range.

Fixes: b2ef9f5a5cb3 ("mm/hmm/test: add selftest driver for HMM")
Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
---
 lib/test_hmm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/test_hmm.c b/lib/test_hmm.c
index 63226caea5da..545e4d39e621 100644
--- a/lib/test_hmm.c
+++ b/lib/test_hmm.c
@@ -315,7 +315,7 @@ static void dmirror_do_update(struct dmirror *dmirror, unsigned long start,
 	 * Therefore, it is OK to just clear the entry.
 	 */
 	xa_for_each_range(&dmirror->pt, pfn, entry, start >> PAGE_SHIFT,
-			  end >> PAGE_SHIFT)
+			  (end >> PAGE_SHIFT) - 1)
 		xa_erase(&dmirror->pt, pfn);
 }
 
-- 
2.55.0


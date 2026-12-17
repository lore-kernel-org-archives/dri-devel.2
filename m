Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 797C4606A32E
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 04:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ROmLL5/H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C9FC410ED6A;
	Thu, 17 Dec 2026 04:42:48 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C945910ECBF
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 04:42:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797482561;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Prx5en9AmvAAILVnDHN3rFikpz0jXi+ynyhsqZGYMvk=;
 b=ROmLL5/H4MRwR+KbSaUN2WyAYrmf6Eih+yOGjJGFIu0giQy66lZpZGGF4d75slqENjYGYT
 eivsEIg+656rwJ47by6Op/FYGhm/76MYaaxWBrTmsL4NRyHkWL8z5Bttf/eYWR3UjBUcd5
 F58D+oFkfC0BXreKoKB3AyvwfD1jLm4=
Received: from mail-lj1-f200.google.com (mail-lj1-f200.google.com
 [209.85.208.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-438-qUbLcXf4N7qrinGFnn4qBw-1; Thu, 17 Dec 2026 04:42:39 +0000
X-MC-Unique: qUbLcXf4N7qrinGFnn4qBw-1
X-Mimecast-MFC-AGG-ID: qUbLcXf4N7qrinGFnn4qBw_1797482558
Received: by mail-lj1-f200.google.com with SMTP id
 38308e7fff4ca-3b00da38332so275501fa.3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 20:42:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797482557; x=1798087357;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Prx5en9AmvAAILVnDHN3rFikpz0jXi+ynyhsqZGYMvk=;
 b=PH75cZKug/PSCvJnlIYt7i+oDRgvf37+XPVzraanwyJLcnNlv2x8vMVZ8T5D410CoZ
 fg+tLsN0VCAwYdMi6aPclzJzCIiz924HmF3bNEjTTpmI0cpe65uMj1s6weODBsLmSfev
 MFOD93M32TavkxJEwwghkWQEcDgklPtYfJqTu4GtcO0xl0s4XzyHjDAbcqb6q2/o8TPX
 XIFVbCNE+SRAwqal1srCBC7EyLahHcGmVC9L5EC2O+90VKQBQvhLJR8Kw1EwcAwqg1r5
 rLSyevEmT2DKcprg9ODgtqsz60UwHLRAyzViP1jA1OJmKpp11zWFEUnRzJrLTbY3DsCc
 6tqA==
X-Gm-Message-State: AB4q+uFl8C6qSXrwhIE0kveO4aqadHPwzQp6O3scPiXA7v5RVwIj3G4L
 ywewCiZVFXdUcTsFmfKqwvXE7i4p3mki7n+dAwiYjnvz3aTfRiOYkhU5J2F2V7EQEmvvASG/xpp
 NRqyr2KbQ8+aVnSUtgecXznzLwgKTmMnota+GlytbihOcdxsnjbRkpvnMpEx7k5wRY20F
X-Gm-Gg: AZFdTZfCl8PGgX1QgFqj2Xl8t+qYySk7NtbWQpzNBH4mZSJuKVMYHitmEOZKMQz5tRb
 +CMuWHsi8O61hMw+U1i1J74OHLmt9V7YAIpNj7Lr+UJfSVmjp6MVo7gyIuRncD2y1IXLZ7vSj37
 T5IwdUOhUJIjWMXkoye1xYoeMyUUfBdl0gYXDtCRiM84WLD6XnYxojPaodaagk8UrCyUM7SLxDD
 e12vlFQcbsP8LQAyOD+OS6AfMyE7mtCBErTmDZCY/K7IKBwaoxan40U8nehS+TZ3y+ps+/G0yTN
 ivG18isNkNMxvFB3HohWnb9qqZheELwPj6pG4IRnjNKhbKbVcrX+h/wtdRo5SVa89j+TShuauvf
 wnSXHcsuEE7f/w4DaY3Pult0ENypqv4/t20fXDfI0vtyo7RUr1oOwBzJ87zmoqaTJwju4KYcoe+
 Yzv8e+
X-Received: by 2002:a05:6512:3d0f:b0:5c1:4a8d:9f15 with SMTP id
 2adb3069b0e04-5c55af0a4e9mr174055e87.17.1797482557491; 
 Wed, 16 Dec 2026 20:42:37 -0800 (PST)
X-Received: by 2002:a05:6512:3d0f:b0:5c1:4a8d:9f15 with SMTP id
 2adb3069b0e04-5c55af0a4e9mr174042e87.17.1797482557021; 
 Wed, 16 Dec 2026 20:42:37 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.42.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 20:42:35 -0800 (PST)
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
 Suren Baghdasaryan <surenb@google.com>
Subject: [PATCH v19 01/19] mm/Kconfig: changes for migrate on fault for device
 pages
Date: Thu, 17 Dec 2026 06:41:50 +0200
Message-ID: <20261217044208.3464597-2-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: zTwpT84kt5yQvVAxLyne_Kxdwbp7uklpaDcpTledYOs_1797482558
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

HMM depends on MMU notifiers. With the unified HMM/migrate_device
page table walk migrate_device needs HMM enabled.
Enable them explicitly to avoid breaking random configs.

Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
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


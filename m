Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3508606A687
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 17:17:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Jtwq/X3k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 57245112122;
	Tue, 15 Dec 2026 17:17:04 +0000 (UTC)
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3BA3E10E92A
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:16:58 +0000 (UTC)
Received: by mail-dl1-f52.google.com with SMTP id
 a92af1059eb24-1b589050416so1323323c88.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 09:16:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797355017; cv=none;
 d=google.com; s=arc-20260327;
 b=mIKWAYoylDMdgWuRHz+7FUFenWftmHn3twOjfHOFwqNp1QLZ2APLAjwP0B1D3Fngho
 A60Ho5gH6y1HnIJLDK/IOifP1rYwVctriHofZKQb81Fz5RQ1cYv8X6BDLIWNjA3CQwbO
 7MG3sm4oNU4UIx2J/n4k/17d285PNK4V8d8FOdf5vrYPTvuo/HtcVXdwdb0tYtZNtexV
 r6qcUm78kxvZV7wWaMr93DK/rHYqJutsX6PZu3d/Oh/lYOQ5KJsgXYIgf9co1WYluiYe
 QzK38V3GUnzSHXab+8jxVKnn9AENBN8Y6tlICQ7DmMpM7/1ZwK+ZPVySM18UqU6+/D/d
 l7fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=Y2oBUcVz2nb39f2FHfcygXAm029JJTzY9C57OyxXwqc=;
 fh=GOlludtFrZp8ufHY9jAkTT1qtodiWHVoQVyHCxdeMDY=;
 b=PcmDF3Gy3WND+kgjBWHmObW0DQ1e3O89eQfgTOG+VSDGsJGLNs/h98YMb+OLaSzLH1
 C/hnq6d8/BtMjYIMxbGhv1EH+bVzMGKVc5gT+apv0mV8z/zI8nZzwyyF7jcsnsFztQee
 Dqo/wkxl0sLoSdNbJ6Lk/99jRS86ODX8q8fQzFjYnZfsvPxVNqTizXuVWYQ0kXgk+T+q
 7juIiOJNFg9efLWKwYlt0RCD736vRQW8FE+4gV6XqqSKxq7TyzJ+smmgotpWgwvyeItq
 4MRDtQ0zlVBmmcTmhCfJ/2C6u3zlqcV4iYNbA5Fsvb++lrn8uHGB6LEUfJADFg08dod1
 xlAA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797355017; x=1797959817;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Y2oBUcVz2nb39f2FHfcygXAm029JJTzY9C57OyxXwqc=;
 b=Jtwq/X3k0V/E5W3f/KVM0DW20an4UZnSv+YHBThJ48mBmbFlgEGP9/f3W/U8NvGC31
 /U3cmG0sWyZgD4JU32YzmiuVsBJCrN+NFsisdV5JNbTw2q6IBwnRx9I/a7cpzmN/M2aE
 LV5jf+Tci+4K0325xCAV+fCaZZwEudJciu+rOvquQmDCYkhwNK+amdCuR5Tod2U5X+Oz
 VkjYhmDudA2b1soSMCsWd6NQ4c4DBjC+iwArN/oHjmO9SmG3DqmqnET2in1U0FA29D2e
 zrnu6cEkPQwjwNoGdtHt9wR9I13bHJBhUd532hWOi+tZOqdq68dbomPJ0KgAG9MecbFG
 8eTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797355017; x=1797959817;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Y2oBUcVz2nb39f2FHfcygXAm029JJTzY9C57OyxXwqc=;
 b=B2ecgp/6W08NnsJ3WCbXyVYctbMZAYa3mp5ir+toAtwlL/VxqJBXl3bCO9Zuy/I5vH
 Zv3JOFIZw1T7XWgkAHHoxnORUurQn+Vbd7IE9zMn1q7C0MiitB4wx9hLfDBve30Pi56E
 N8kN9vW/IdOI/XKuR+Xi3Im1qdDWmvP+3USdj0uaYBYfMOxnzNK/vzTC57rwzuE8oKIW
 WtNhoms1E0gyYzowGEGU19wujWJDP4Ib9c4aOlKNiFMsgpQ0VPp601aRjxgKou7gwU5q
 R3Sdg7fXr1O8slSJZ+GrPpFFBB5wsvSarO0v3XwaxOUWUsIpDNmBeHb6jcDX6hq+CWHr
 Y6DA==
X-Forwarded-Encrypted: i=1;
 AL+hErGDA9PbSZfONu8Yue8kjrUu73EKE4HR9p3J6uTwNiGM4huR6BTb1ixwEsNC1y9gzCfTTL3wRObNNsg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uELbQ8KeZ/X7zKl/aZxy1m2UXHveQ28WE8nGB293VLs41IMfoni
 dJ4jV8tdV5W2k0W4+/SYyyCXQq6KfPKofZT44dHnKC9tOjl4TcTX8MD0TMsLI1SeTBKvKmB3s3/
 O8EPm7nszhdqhDOLMeN3f9aoRY+DHfQ8SBQRTsCUz
X-Gm-Gg: AZFdTZchqkOiIQ+sbNZF7JEjXAnUajBw3t8guFk0UxIvwveq4fY9/Pf405jEW8IfpAm
 l5UX+sQzndPMXpywfZ9DHGFOoRKm2Tq7zDHCbNgy8UvNCE3e/Gz++DXDK6OGti2NJsldP7GauX+
 6DdsB+UGFSelEQHOWjooF8co1uzAaeVU6X/TqG88szdbdRZKcYcUumMDodRaHcc2lf/ZOiX6FFh
 K8+QmUOLAP5JZMpArexNl1G8+//Q/ffabFiGwQJpQv75MuFH5TGoJcXX2E6iuvEEgGhMHkEwgd5
 I3k34SygrxYLtMrgQ25kcMFQNlw8OVzJuDB6pDfYMpX53Ib8BEjYme/bYXbWuqfUdN2ULjoDJWP
 Mxj2DXnvpb5WCQYImRTq8FtKaP4qLAkiDqnz+hq+GGYiiwgAPDYviNazPOPZu4/7yPsRFRERTUp
 EIH1V+pUS99N5b
X-Received: by 2002:a05:7022:b19f:20b0:189:d6bf:7eaa with SMTP id
 a92af1059eb24-1b85bfa2359mr100901c88.16.1797355016504; Tue, 15 Dec 2026
 09:16:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207133807.3175503-1-matt@readmodwrite.com>
 <20261207133807.3175503-5-matt@readmodwrite.com>
In-Reply-To: <20261207133807.3175503-5-matt@readmodwrite.com>
From: Alexander Potapenko <glider@google.com>
Date: Tue, 15 Dec 2026 18:16:19 +0100
X-Gm-Features: Aa3M54r3dfo7-MvqmdLYREZjOG4QDMtpksyO75Lw2xdVD_7NYVG9AX8e4Q7dLuw
Message-ID: <CAG_fn=X-3GqCjG0F56BxtjOyZ9iY4ZYc22SN7n5kMksD+WyGSg@mail.gmail.com>
Subject: Re: [PATCH v5 04/10] kmsan: use stack_depot_fetch_into() for origin
 reports
To: Matt Fleming <matt@readmodwrite.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Marco Elver <elver@google.com>, 
 Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>,
 Oscar Salvador <osalvador@suse.de>, Vlastimil Babka <vbabka@kernel.org>,
 Harry Yoo <harry@kernel.org>, 
 Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
 David Rientjes <rientjes@google.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>,
 Catalin Marinas <catalin.marinas@arm.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 Jani Nikula <jani.nikula@intel.com>, Jan Kiszka <jan.kiszka@siemens.com>, 
 Kieran Bingham <kbingham@kernel.org>, Omar Sandoval <osandov@osandov.com>, 
 Caleb Kan <calebkan1106@gmail.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, 
 kasan-dev@googlegroups.com, dri-devel@lists.freedesktop.org, 
 kernel-team@cloudflare.com
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>
> Update test_stackdepot_roundtrip() to use caller-owned storage while
> retaining its frame-count and kmsan_check_memory() checks. This verifies
> that the copy-out API returns initialized entries to instrumented callers.
>
> Signed-off-by: Caleb Kan <ckan@cloudflare.com>
> [mfleming: reworded for compressed frames]
> Signed-off-by: Matt Fleming <mfleming@cloudflare.com>

Reviewed-by: Alexander Potapenko <glider@google.com>


> -void kmsan_print_origin(depot_stack_handle_t origin)
> +static void kmsan_print_origin_with_buf(depot_stack_handle_t origin,
> +                                       unsigned long *entries)

Would it make sense to explicitly pass the number of entries here?

Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5631E606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 11:08:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PqkIarC8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C187910E376;
	Wed, 16 Dec 2026 11:08:18 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D0A1910E376
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 11:08:12 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so13367635e9.2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 03:08:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797419291;
 x=1798024091; darn=lists.freedesktop.org; 
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZvO4+6cfayLljQRTQuVnfVcMenquI9K5jr3dLX/2y/o=;
 b=PqkIarC8X6jUSe7OyUvUeUnqOKYhTrGaUGJXgRa36HsfGHINhk4p9sOXYGVY6hmGYU
 p5hVgZfwh4bJEF2UfkdZaRAgQcqpbT+vk7XwKw9ebA9wSM2SMpW2JxtWdqt/xP3TqmYf
 GWPkJLHqV14OokD8Le304+w68ZApdT+mXe3wO/+KeflaMpJWCCFr7W/rDGKaCIQM3x4y
 9F4q1K8Mii5rLJFLpkxj8Cze0cqLYxNQ3S69EzufcGe1mY/OU/FV1awvLG0JWL28CQSB
 OfgPPR6AnZWWOmbMQhUUkLgRkSdNP/y30M7aEsXp9N/wSiWHnsFLfq97PscjcH6mypbb
 f2uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797419291; x=1798024091;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ZvO4+6cfayLljQRTQuVnfVcMenquI9K5jr3dLX/2y/o=;
 b=RCUHso88IiUdx+t7TnNZt3fZR/SBMpnmf1dJ2rdslELCdYtMw3+ANYgF9Gh53VcMgI
 LTpc8zumyal6e/FiHsi5azchDVFinpbYShdVWNU/L1gtgv3t+PoZCtgRdWj+eoUNtbqW
 anmffm4Wx39sbhmH9vWlOPi/heHPJXv5piOwa0MgQufi23cBPS8MKW0EarQOMW0A7Qn9
 ptkBdJ3p2n4A996nTc8ezoLjf/h5JfAshFEtThkvsltoJRqUBi9yQrl1ZZkDs6bDVmCy
 ysgL2hjmmB0G/YLRLjbGifeDN4E/fUvo3stC5xR8bAvhYUPRLyhIaowlOtUVAiamElFv
 Qc0A==
X-Forwarded-Encrypted: i=1;
 AL+hErGY74gP3gkpUlaju/lRT34xL1jAKgTJdAPRLlCLXr65ZT+GRkwgkyayXF0rZxrdAKje9Y19aVm5SAA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHKiIjXEKlvOrgCAWyAZsE48sRpsijAd9BL/+cnhsHGZ/clbAsi
 mhAfVt9xdq1Tly2OJyhEef0cuji5NacN6QkqdgUFGQai8u0oCkvA+7SxefRKQYBNAwc=
X-Gm-Gg: AZFdTZeY5IkSBbBz8hUYVJ7RUgeC4uBuAUIZijpXlyDGsl7IXCwkaCHvwX7lCn5jDOr
 2NR8echlAQBRG2rLgcVWqffRiTNVwbKMFDGROzZbqPX5fvITu5xVpIcFmr6LuQ7Ak+kIhvS+9ry
 XHiEVaOQHOWgXM6qeEfVAcoXnwaozP9CmC+xzGilWp+9mo/cEtHwrz19lYT+GDN6KMrCQXQEcn3
 ZGuCYHjr0i6hxRpbA0MtQtDG4ZP9mt43PijiOKCT5OEzYW9TqcwjcI3cmj1FbLpgiQRDh3CgV+5
 fyXFauRpw/7PL2S0JyEU2/lWKRFGe6qnhDNlTQz6uWGCZYaWJnq8f4GOFqQDqLIU9kUxv8alu68
 kyvlGdWtZC6ZdmQgvzUKIOudpWnFLgQfIV656g2KvxeTkk3vNnllxF9IUTJ7FEwVwCUFUXHltzi
 TjSa6f0NK2aAMSH2EwswXJOKIsLB7fz5cZpl3iKElH9EkXSn9U3nHtHNVx48+S9jzs5hvzLqIya
 HCNjRhbpc01Av/6XCKKjuFQl7khKlnW17V3ciaJlhqK1FXqT4s1H4ig9qxy2Fr0CZQ3dKXfwNpO
 Swtg2O/xaC3kTIU/qQ4gI8mABCcXx+ReNGmp
X-Received: by 2002:a05:600c:310e:b0:4bb:6687:5394 with SMTP id
 5b1f17b1804b1-4bd936bf32dmr35605375e9.9.1797419290669; 
 Wed, 16 Dec 2026 03:08:10 -0800 (PST)
Received: from localhost ([2a09:bac6:37aa:ebe::178:1e])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd93490ebdsm33024565e9.3.2026.12.16.03.08.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 03:08:09 -0800 (PST)
Date: Wed, 16 Dec 2026 11:08:08 +0000
From: Matt Fleming <matt@readmodwrite.com>
To: Alexander Potapenko <glider@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Marco Elver <elver@google.com>, Andrey Konovalov <andreyknvl@gmail.com>, 
 Dmitry Vyukov <dvyukov@google.com>, Oscar Salvador <osalvador@suse.de>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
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
Subject: Re: [PATCH v5 02/10] stackdepot: add caller-owned stack trace fetching
Message-ID: <ayJxCUl3hOEgndnl@mfleming-Dell-Pro-Max-14-Premium-MA14250>
References: <20261207133807.3175503-1-matt@readmodwrite.com>
 <20261207133807.3175503-3-matt@readmodwrite.com>
 <CAG_fn=U+4jFkDWbr5bcY3vUCR=VetGF+wdFSTd+yvoUNoPxARA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAG_fn=U+4jFkDWbr5bcY3vUCR=VetGF+wdFSTd+yvoUNoPxARA@mail.gmail.com>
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 03:34:43PM +0100, Alexander Potapenko wrote:
> On Mon, Dec 7, 2026 at 2:38 PM Matt Fleming <matt@readmodwrite.com> wrote:
> >
> > From: Caleb Kan <ckan@cloudflare.com>
> >
> > stack_depot_fetch() returns a pointer to contiguous storage owned by stack
> > depot. That cannot work once a later patch stores compressed frames, so
> > callers need an interface that copies the trace.
> >
> > Add stack_depot_fetch_into() to copy a complete trace into caller-owned
> > storage. Leave the destination unchanged when it is too small, keep a zero
> > handle as a no-op, and document that callers must keep the handle valid
> > while copying it. Warn and return 0 if a caller passes a NULL buffer, zero
> > capacity or a buffer that is too small for a valid handle.
> >
> > Unpoison the copied entries before returning them because
> > lib/stackdepot.c is not instrumented by KMSAN. Add built-in KUnit tests for
> > exact and oversized destinations and zero handles.
> > Later patches add tests for stack depot internals.
> >
> > Signed-off-by: Caleb Kan <ckan@cloudflare.com>
> > [mfleming: reworded for compressed frames, WARN on undersized buffers]
> > Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
> 
> Reviewed-by: Alexander Potapenko <glider@google.com>
> 
> But Sashiko is right, the tests are worth skipping when stack_depot_disable=on

Right, good point. I'll fix this in v6.

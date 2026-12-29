Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC3C1606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 00:51:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iFPVbyFf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EE26510EB71;
	Tue, 29 Dec 2026 00:51:17 +0000 (UTC)
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com
 [209.85.221.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9958A10EB71
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 00:51:11 +0000 (UTC)
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4f16b711e33so904115f8f.2
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 16:51:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798505470; cv=none;
 d=google.com; s=arc-20260327;
 b=JBC7R0GnZTJDHTcX77X8CFUsMO8w0D5oVHWm6eO42DKywUOKdS9FEbCMvyW9Q3H4Qr
 ogCjZ2zRx6fEXw6BxuGuOAUwWzCZDC9NYCwR7I1vA+rQy8VGrHoXS1ErY4OZmC59+Q1i
 6aA9RZO3xAs2gGzXM9Fmc38lTWEyn9HSpgREITYxujGo9wNALFeSfWPtAsutZh+06OnB
 MVfhtdPhjevW1lr6DokVykJBVNxfrmZqJbp0MIZBOmmNu5FaCRegDOKJ42CiGIWf3bR8
 iiHrZVdearJDvsxxobO0i9NKmvvl/8x9lcdnOlfyvrShfwRqE2TTOoMCYClAbGUIut8B
 rHXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=SSjPCssOWtQOxx5lu16JOrmNV2TJSnHjGuk21bV9r7o=;
 fh=V597L7cn1usE/S14TawUcgHz6uNc+vl5n9fRps/QDIc=;
 b=ofa53zUA91YObEAmkl2vNRFOtBmDumP8vOoVbXtJ3UbXyjBRJVR/zy29/+RccxWmRN
 TjoAvojmc2KCY8yZpgKJKv8RULrZtisAhuOI8eFWtouFDzhFI9ARfdOfcvVeylIGlrPj
 4P2MNRYM9kpBuB3ANLruVirrJz0skPVupA1+YpuK0SHx46ykDYxv4GFugRP0IIplkuC9
 BjEUY/mi9qIA6D66U4y0uazpK0pJCNTN4EntL/wtRfWbVpDdk9ljyfJ64rLK1iZ45rGB
 vfMV/0XTO7r245HgMF6SLcv76QIqTvUWeU/OJv9xkJGrFPWYLxoss/1vAh1ECFCsPV71
 BnQg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798505470; x=1799110270; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=SSjPCssOWtQOxx5lu16JOrmNV2TJSnHjGuk21bV9r7o=;
 b=iFPVbyFf0vniZcrpIG4NRW2lbjsjgZFyePnpFJuBssyZvVCbL6DlvlGDWhISHy9BUa
 NwI2/enN4hsZ2fTwBxf3eHzvyar5dciSby46GyYejzpZ6gAzOiMSFuy5kTw4F3hOGHK0
 kMu/d3TvP7eRyktCUG6NMLHYLaAa3S1tMaj0/oK52cTGqNVGhzcoiIg2CPajnxY9jHWi
 DTSgjSTVXbC88fk4K6TBPAtbeqsZaXg4HMBYuUR1aSbZSWP/93WNOBo0ZCS3mI+/FyXQ
 h9EF9A41vr4lKE0AqKhivyCqoPv+xORAaeyS8IP8jGuNbNrLOUEQCUUwU9KvupSuT/mg
 3+WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798505470; x=1799110270;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=SSjPCssOWtQOxx5lu16JOrmNV2TJSnHjGuk21bV9r7o=;
 b=GfGVDneNhB+3VwYfPEdJpjBDsQion8+I08mhpHoy33a6mRozHIuR3FO6DLkgopVThW
 AgLZOIrK3lMQsSuJtgW9ppyo6CuzjOkCNSE8y3UINm3zwt9Kd46CxvwSRC3Ix+izzk7L
 GagUMpMMolLN1BEywSY2QZx8GkL6oVjGpk2o5KrRVQQoHXwy9wCgmDuNAB2vB9wTtNQH
 CuDjQBN2lV1eJ2akxMiHubkccuDhU4cnHHUZOwqg8ReipZdy4as3kzB/DgXuL3nOuEp+
 giu9O2isVDUMhumedPmFk2c9M84ZShLBeve6CU3eJ+XYfs/vLnqCdqi/RIvJD0lSQlhG
 H/HA==
X-Forwarded-Encrypted: i=1;
 AL+hErFJLNcILR4bwBtcDT7pk9dbD5yzTwo++Y382x0zor5m7U4I0pzhS0pGAXNjLLMwdWY8IscG3NQCnhs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEQ921HI1oC0VxE24H1W4VlpTdfbgKrwyYl8MZMA/meiWu+fkcr
 A2OGehZZJuptwkTB+Z/ARhMTVsLIZtCjH/DyNzviylnTLFS6EWtoXRa+XC+X3gPa5anhkbok9gs
 W7iwC+XrH08Ha6tKIfHyAm3432223N6Q=
X-Gm-Gg: AZFdTZerm7GOiWnv3cth9Y63Gx++OnlaVxXFOzoP+EKff3rH01UvA7/jmOCtvIm5YCE
 Z6NJ0GcBZdV/0LHWkjN7BhKv5nC5tCtN0iMreFhEnm6oeWxdeej92MN6dYuPF4qJnd6ZwTgg9Ic
 ZgsGJbIELjwpFq/6/5TNPrfkePgfo+uiI4EA69Sy85wKcOrtUoiAZNuaWurhfQjG4MbFV8pVrl0
 Ck1GDox/ZFVfIQLmfz4s8+kOUUr6STHhZTes5/xco58SOPq3R79bs0jWkzvstY2Fgo5m9U2JDKd
 Y5R6rJSPs+S/NYmd0VWGztciJTfdKi8Sx0eYFXtj5UbZXn5sRrKSHkqSffAgdr2zMMvL0eTG679
 5mjvYTjdY4XO8BR8S0Gj/i2gVuNcTBFrnqL2D7VxqzqhVWGeErk9oM0F4ucOcTBAZLocAEAHVSc
 hVWeDjpOgizCBpbFuj16HhxDFO3VwIcmP4t1/JAQ==
X-Received: by 2002:a5d:64c3:0:b0:4f1:62d3:5d0c with SMTP id
 ffacd0b85a97d-4f162d38a29mr11229441f8f.1.1798505469461; Mon, 28 Dec 2026
 16:51:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261225032700.373286-1-gyula.sbk@gmail.com>
 <bdb5fd0f-9628-454e-9251-d9060d286552@igalia.com>
In-Reply-To: <bdb5fd0f-9628-454e-9251-d9060d286552@igalia.com>
From: =?UTF-8?B?R3l1bGEgU2VixZFr?= <gyula.sbk@gmail.com>
Date: Tue, 29 Dec 2026 01:50:58 +0100
X-Gm-Features: Aa3M54r2eNf-zH3M5GjUISw0KMmKaWgKgXmz6wztaMCodvmy89Px92bq-Jb-Myc
Message-ID: <CADpv5=39s-6Uz1pFEpCNmpnfg_+JQxs5-V7EyfGi2Fpwu_Uekw@mail.gmail.com>
Subject: Re: [PATCH] drm/amdgpu: bring back the bo list mutex
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Simona Vetter <simona@ffwll.ch>, amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, stable@vger.kernel.org, 
 David Airlie <airlied@gmail.com>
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
X-Spam-Status: No, score=-1.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 28/12/2026 09:43, Tvrtko Ursulin wrote:
> Can you a include the call traces of the two threads hitting the
> race?

Here is the KASAN report, trimmed. I'll add it to v2 as well.
amdgpu_cs_parser_bos() and amdgpu_cs_submit() are inlined into
amdgpu_cs_ioctl() in this build.

  BUG: KASAN: slab-use-after-free in hmm_vma_walk_pmd+0x17f0/0x1e80
  Read of size 8 at addr ffff88810ac69090 by task cs_bolist_race/160
  Call Trace:
   hmm_vma_walk_pmd
   walk_pgd_range
   __walk_page_range
   walk_page_range_mm_unsafe
   hmm_range_fault_locked
   amdgpu_hmm_range_get_pages [amdgpu]
   amdgpu_ttm_tt_get_user_pages [amdgpu]
   amdgpu_cs_ioctl [amdgpu]
   drm_ioctl_kernel
   drm_ioctl

  Allocated by task 160:
   __kvmalloc_node_noprof
   amdgpu_hmm_range_get_pages [amdgpu]
   amdgpu_ttm_tt_get_user_pages [amdgpu]
   amdgpu_cs_ioctl [amdgpu]

  Freed by task 161:
   kfree
   amdgpu_hmm_range_free [amdgpu]
   amdgpu_cs_ioctl [amdgpu]

Task 160 is in amdgpu_cs_parser_bos() and still filling its range. Task
161 is in amdgpu_cs_submit() and frees what it finds in e->range, but
task 160 has already put its own range there.

The NULL pointer dereference is in the loop that compares the pages,
after another thread has set e->range to NULL.

> Which fields would that be? You mean moving the local state from a
> shared object into each submit? That would be better in principle I
> think but without doing it I don't know how backportable it would be.

Yes, that's what I meant. The fields are range and user_invalidated.
Only range has to move into the parser, user_invalidated can become a
local variable once the comparison is done under the lock.

Each submit writes bo_va as well, but only with the root PD locked, so
bo_va can stay in the list.

> I assume the userptr checks cannot be moved a bit lower, until the dma
> reservation has locked all the objects due locking ordering issues?

Getting the pages can't move, because amdgpu_ttm_tt_get_user_pages()
takes the mmap_lock and that has to be taken before the dma-resv lock.
dma_resv_lockdep() has the same order.

Comparing the pages takes no locks, so the comparison can move down into
the second userptr loop, where all the BOs are already locked.

> The problem which I think predated a300c90f0090 was what it one
> userptr is on two bo lists. Then the userpage_invalidated check under
> the bo_list_mutex but *before* the dma-resv lock is/was also racy.

You're right. It's a separate, older bug, and the mutex doesn't help
because each list has its own. I could reproduce it with three
submissions of the same userptr BO:

- A gets the pages and sees that they differ from ttm->pages. The
  process replaces the pages before A has the dma-resv lock.
- B gets the new pages, stores them in ttm->pages and submits.
- C gets the new pages too, compares them with ttm->pages before taking
  the lock and sees no difference.

Then A gets the lock and writes its old pages to ttm->pages. C gets the
lock after A, still thinks that nothing changed, and its job runs with
the old pages. amdgpu_cs_submit() doesn't catch this because the range
of C is valid.

In my test the job of C read pages which the process had already freed.
I can send the test off-list.

> Maybe in the light of this it would make sense trying a proper/full
> fix to see how it would end up looking.

Yes, v2 does that in two patches, without the mutex. 1/2 keeps the range
of each submit in the parser, 2/2 compares the pages under the dma-resv
lock. Trees which still have the mutex should only need 2/2, but I
haven't tried to backport it. I'll send v2 soon.

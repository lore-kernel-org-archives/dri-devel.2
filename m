Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B5C7606A693
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 16:02:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ffwll.ch header.i=@ffwll.ch header.a=rsa-sha256 header.s=google header.b=CKBP1XIn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BD53910FC8E;
	Tue,  8 Dec 2026 16:02:41 +0000 (UTC)
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com
 [209.85.221.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 33FD810FC91
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 16:02:35 +0000 (UTC)
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4c84abcb7bdso10014f8f.1
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 08:02:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ffwll.ch; s=google; t=1796745753; x=1797350553; darn=lists.freedesktop.org; 
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=f/1XTCZ1TyfGHo2h+5EeSits4F2QaMALxBhxzvn+Bvk=;
 b=CKBP1XInCkuvx3OW1tbs6Hg8uNJFNYNqAQs7JWjWE2Me790YPA920uGFgtr8JpkBA2
 GC0TcZ1ONCZxhl4VO+ZDj2Q8kCk3Sj9oeob7cFWBAn4OYhVIbT8LuffpPK9YYXwHcgtt
 otixvMD1ZOVC8bY97v0lHV6j7xzh0rkSMt5OA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796745753; x=1797350553;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=f/1XTCZ1TyfGHo2h+5EeSits4F2QaMALxBhxzvn+Bvk=;
 b=M5cPfsIhCh6jLa8hAFPXgkV7lc7VJih6ElE0CzuvvRSK4VJMOOF9RKQf2royhqL/jJ
 KdIOyLtOhG5g7MCr9fs4VxPIXlBfWuIayVV9uV7PrYXIPjZC1kCt/ZaOkkmdC7/+YOct
 JUefxufiCQV3DUyo44igDdsnKwgGGE/AvQjv2qRleyYQaNycllSCtTzrjMeVYv5r4gWl
 8I9s+M+69N10/5DQsdSt+45cp9ZM6LyyHQXVsoIMBNWOBuvQ6DPKVe8dtoR20UPFgGTe
 AH8lrCpNwbfEie/y6igm4lI1dGjsqIl22MGtOdEaiUvaTP+y+F0YQOLFJZ8Xb+2vT7sj
 s72A==
X-Forwarded-Encrypted: i=1;
 AL+hErFZ3ZcemRmR37sNuo188S2M4fuq9l3p82FsJxM+dX4F60zbE8wopqMdQwuf4IV11fJz1Hu7NCY2myU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFREk020y40hR9gSVVosfladvnonc5mFRMn5Xxjmv111pcrWSCV
 xRVH7/kZYNPybOysy5zCbeS7br95M3xbxjQXK6Aoi8T/BCn2+XhNzB0CuWJnRslAFGY=
X-Gm-Gg: AZFdTZembBVuXBhJIMWSF2+f7/HH0uRjwNUIMn0MxYXrZsVPartVIzIpIzCGQV5i5ob
 MHsnjsCjsGNvr+wW2dSnq/T9l9Zcx+Jvytuwf9CWpZOyk36j6nuj+sfYj5nzf0a2W2uEpHCw6Bg
 08wsSCr6mFjSXRYgoxzrxpQbvvdJUIv36ApfWXycxoy1Dsk0jKcQPe7JpaVLOhkiLXE6L/DvfgZ
 7fv4ikEh3J/NLQgA3b89ZTq69pfQivj6rmfxkFdtBxJNOvhe8SyJnQRJST9X8eGg33rKbHMNdCo
 bP4L1ZlSW2h8lQyPY14NdWMi6qPHvHekUuIQpqH/bPzSXYiyqRhJBJNJTzPgnzE3eyZIN0/zsdJ
 PIGA0wD8WBGoHE+QZ4ENa5HwMXMJIsPuhqeto4Sshi3Y0/HdN2bz8DsG+p9m3MFWcFYOPISLwGg
 Wr3/8OMvpR+0OKamoeij6azMxRn6kX+IZ0i54Khs2NRvxjNwp2b/1PTWdXiCRV4+jbjiBStrn86
 4Rcr3Gkvyk7NbP/pyXuykNaJLu9RfZw8v+2/6ve5mok3Br6xrz1OyjDRDNc9LwfRXo53ykkAycX
 xPwOi1kPzImb9ZJWNQAtn5lBVp/HiwDaGPznam85Qdsh1Tr8WLusdTupk5NG
X-Received: by 2002:a05:6000:603:b0:49a:fbfd:92c4 with SMTP id
 ffacd0b85a97d-4d1ea69e2ecmr29458869f8f.29.1796745753288; 
 Tue, 08 Dec 2026 08:02:33 -0800 (PST)
Received: from phenom.ffwll.local ([2a02:168:57f4:0:5485:d4b2:c087:b497])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8d22sm34268044f8f.39.2026.12.08.08.02.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 08:02:32 -0800 (PST)
Date: Tue, 8 Dec 2026 17:02:30 +0100
From: Simona Vetter <simona.vetter@ffwll.ch>
To: Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>
Cc: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 David Airlie <airlied@gmail.com>,
 Mika Kuoppala <mika.kuoppala@linux.intel.com>,
 intel-xe@lists.freedesktop.org,
 David Hildenbrand <david@kernel.org>, simona.vetter@ffwll.ch,
 matthew.brost@intel.com, thomas.hellstrom@linux.intel.com,
 gustavo.sousa@intel.com, jan.maslak@intel.com,
 dominik.karol.piatkowski@intel.com, rodrigo.vivi@intel.com,
 andrzej.hajda@intel.com, matthew.auld@intel.com,
 maciej.patelczyk@intel.com, gwan-gyeong.mun@intel.com,
 michal.wajdeczko@intel.com, dri-devel@lists.freedesktop.org,
 Simona Vetter <simona@ffwll.ch>,
 Dominik Grzegorzek <dominik.grzegorzek@intel.com>
Subject: Re: [PATCH 14/20] drm/xe/eudebug: Add userptr vm pread/pwrite
Message-ID: <axgqFgwcrnPY1wmI@phenom.ffwll.local>
References: <20261109135549.4128280-1-mika.kuoppala@linux.intel.com>
 <20261109135549.4128280-15-mika.kuoppala@linux.intel.com>
 <e97d0efc-a6de-4060-be48-c2ca128461b1@amd.com>
 <179490363459.14567.17741084775869143840@jlahtine-mobl>
 <f97d7fe7-99a0-4a9b-bc43-5900f730c1c8@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <f97d7fe7-99a0-4a9b-bc43-5900f730c1c8@amd.com>
X-Operating-System: Linux phenom 7.3.3+deb14-amd64 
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 03:26:53PM +0100, Christian König wrote:
> Hi Joonas,
> 
> On 11/17/26 09:20, Joonas Lahtinen wrote:
> > Quoting Christian König (2026-11-16 15:17:02)
> >> On 11/9/26 14:55, Mika Kuoppala wrote:
> >>> Implement debugger vm access for userptrs.
> >>>
> >>> When bind is done, take a ref to the current task so that
> >>> we know from which vm the address was bound. Then during
> >>> debugger pread/pwrite we use this target task as
> >>> parameter to access the debuggee vm with access_process_vm().
> >>>
> >>> This is based on suggestions from Simona, Thomas and Joonas.
> >>
> >> At AMD we had a legthly discussion if such an interface would be necessary for AMDs debugger interface and came to the conclusion that it is *NOT* a good idea to have this.
> > 
> > I'd like to refer to our 2024 December discussion on review of v3 of
> > this series[1].
> > 
> > Quoting myself from the end:
> > 
> > 	"It seems like the peek/poke access to userptr is the big remaining open
> > 	where opinions differ, so maybe we should first focus on aligning on it.
> > 	It impacts both core dumping and interactive debugging."
> > 
> > Then from same series review, we took Sima's suggestions[2] to be
> > implemented. About one year later in 2025 December we got your
> > review comments[3] for series v6:
> > 
> > 	"But from a ten mile high view it looks sane to me now."
> > 
> > And quoting myself:
> > 
> > 	"Understandable and thanks for the high level check, we'll continue with the
> > 	current direction then."
> > 
> > So given v4 (which you gave above "looks sane to me" included pretty much
> > exactly this patch [4], I'm bit surprised to be starting to reiterate what
> > feels like our discussion from [1].
> > 
> > I'm hoping we can agree to a disagree here. ROCm maybe doesn't need
> > interface like this due to requirement of ptrace_attach(), GPU address
> > == CPU address and no kernel initiated core dumps. We want to avoid
> > those limitations in our architecture as discussed in [1].
> > 
> > After you very much seemed to agree in the direction on [3], we've
> > spent 2 years incrementally addressing all the other comments in 7 new
> > series versions. Thus I'm not really a big fan of reiterating the original
> > discussion, so excuse me for being bit irritated here.
> 
> I'm mostly just explaining our AMD internal discussion results with our debugger people where we found after a lot of arguing that ptrace_attach() can be avoided even without adding complicated new interfaces.
> 
> >> process_vm_readv() and process_vm_writev() interfaces already allow a debugger to access userptr resources completely without the need of PTRACE_ATTACH.
> > 
> > That is correct. However as discussed earlier the access implemented
> > here is for reading memory from ppGTT, not the CPU address space. For
> > readv/writev userspace driver would have to maintain all ppGTT layouts
> > in CPU address space and that'll simply not fit as discussed in [1]
> > amongst the other reasons.
> 
> Yes, that argument came up before as well. I kind of agree with that, but I think that this is not the point. See below for more explanation.
> 
> > This exact same access will be needed when doing core dumps and capturing
> > the ppGTT contents during crash by kernel, when there is no GDB involved.
> > I don't see any value in diverging the memory access path for interactive
> > debug and core dumps.
> > 
> > I don't know if ROCm has plans for supporting core dumps without GDB
> > involved, but we definitely want to have that ability. And in [1] we
> > seemed to agree on the usefulness.
> > 
> >> Especially since this interface here allows to bypass all the extra security checks otherwise applied to such an action it should probably not be something allowed upstream.
> > 
> > To recap. No security is bypassed, access happens as if GPU did the
> > access. If the address is not in ppGTT, there's no access to it. So
> > access given here is equal to access gained submitting a blitter copy
> > command to copy the data using a context with the same ppGTT. Code
> > comments were added to explain to eliminate Sashiko false positives.
> > 
> > Unfortunately, we can't actually rely on the RCS/CCS/BCS engines
> > making forward progress on current gen hardware as hardware may be
> > stalled due to numerous pending page-faults. Especially when doing
> > core dumps.
> 
> Yes, I agree as well.
> 
> The core point is that David Hildebrand just recently restricted the
> vm_ops->access() rules which also results in more ttm_bo_access()
> restrictions.
> 
> The problem is now when you access the buffers from the GPU point of
> view and using the HW/driver specific security rules instead then you
> are bypassing all those SW checks again.
> 
> I clearly see the use case as well why you want to do that, I'm just not
> sure if core memory management people will also agree.
> 
> Adding David Hildebrand to comment.

Since it took me a while to dig out what exact discussion this is
referencing, here's the link:

https://lore.kernel.org/all/20261112-access_shite-v1-5-988a5c470db2@kernel.org/

I haven't dug into the entire thing entirely, but I think as long as
drivers use the core remote-access helpers we should be fine, no matter
how/what core-mm changes with the exact access rules. But alternatively
just resolving the userptr range to the userspace address and letting the
debugger do the access directly (with a syscall or proc files or whatever)
should be equivalent.

Meaning, I don't think I have a horse in this race, just figured dropping
the link would be good.

Cheers, Sima

> 
> Regards,
> Christian.
> 
> > 
> > Regards, Joonas
> > 
> > [1] https://lore.kernel.org/intel-xe/173392197322.40386.12252741494998606453@jlahtine-mobl.ger.corp.intel.com/
> > [2] https://lore.kernel.org/intel-xe/Z1q3F81k2TkUzKW7@phenom.ffwll.local/
> > [3] https://lore.kernel.org/intel-xe/176520185138.24350.8954844301177099832@jlahtine-mobl/
> > [4] https://lore.kernel.org/intel-xe/20250808104356.3294210-11-mika.kuoppala@linux.intel.com/
> 

-- 
Simona Vetter
Software Engineer
http://blog.ffwll.ch

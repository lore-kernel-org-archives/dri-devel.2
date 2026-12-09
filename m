Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8622B606A681
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 11:38:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l/SfNNpt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CD0D110E6A6;
	Wed,  9 Dec 2026 11:38:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 55DA810E6A6;
 Wed,  9 Dec 2026 11:37:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796816279; x=1828352279;
 h=mime-version:content-transfer-encoding:in-reply-to:
 references:subject:from:cc:to:date:message-id;
 bh=do5CFug47SOOAfTpxmYjcKVQzq2hSi1m1E30hNtARxg=;
 b=l/SfNNptMTG4RE6tZkM0/nHJSH/hZenn5GXYoHcgHTXKXLwGPt2NyPTo
 M2OEn/n+OcgP7KfDoWLjkw1bXBd69KjhyOsRv0nm+rvQlCqCNdKQhU/mA
 9eBvkEWdgzl3FdFrvME+MsoVFeJSm1PFUh9JK3aW2c5/lZanfAC/qpwJe
 nn2Ps19svASPG5IYj1aN52IfUE/y4mmbsCtqaZ2gHSH6BiJ5IubpLf4MB
 pCFWkMYo1fxXEgFjQtJ9BhF2anXgF36zcJdZNynGPNp1D3/IDzQMtprqu
 xUXcmPz6F+eCXr7XKB8CnyQyOCc2aCJTCIStSlpc3HJdIIMUxd4QKk/wc A==;
X-CSE-ConnectionGUID: oS+xQHxsTY+mwV6JL3T1pw==
X-CSE-MsgGUID: F1euwP5RTFGqM3GJ8hDbNA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5720839"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5720839"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 03:37:59 -0800
X-CSE-ConnectionGUID: loPZkBjeTrie5pFincOikg==
X-CSE-MsgGUID: 8VWVRvdqSFOr41tRcaHyyA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15847189"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.29])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 03:37:54 -0800
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <10c269d2-1f7d-478d-9242-057b519debc4@amd.com>
References: <20261109135549.4128280-1-mika.kuoppala@linux.intel.com>
 <20261109135549.4128280-15-mika.kuoppala@linux.intel.com>
 <e97d0efc-a6de-4060-be48-c2ca128461b1@amd.com>
 <179490363459.14567.17741084775869143840@jlahtine-mobl>
 <f97d7fe7-99a0-4a9b-bc43-5900f730c1c8@amd.com>
 <axgqFgwcrnPY1wmI@phenom.ffwll.local>
 <4e9fc0cd-9896-4e21-b497-ef1e44fc1bf5@amd.com>
 <65b9366e-77d0-487a-b89e-b25257314cc7@kernel.org>
 <10c269d2-1f7d-478d-9242-057b519debc4@amd.com>
Subject: Re: [PATCH 14/20] drm/xe/eudebug: Add userptr vm pread/pwrite
From: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Cc: David Airlie <airlied@gmail.com>,
 Mika Kuoppala <mika.kuoppala@linux.intel.com>, intel-xe@lists.freedesktop.org,
 matthew.brost@intel.com, thomas.hellstrom@linux.intel.com,
 gustavo.sousa@intel.com, jan.maslak@intel.com,
 dominik.karol.piatkowski@intel.com, rodrigo.vivi@intel.com,
 andrzej.hajda@intel.com, matthew.auld@intel.com, maciej.patelczyk@intel.com,
 gwan-gyeong.mun@intel.com, michal.wajdeczko@intel.com,
 dri-devel@lists.freedesktop.org, Simona Vetter <simona@ffwll.ch>,
 Dominik Grzegorzek <dominik.grzegorzek@intel.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Christian =?utf-8?q?K=C3=B6nig?= <christian.koenig@amd.com>,
 Simona Vetter <simona.vetter@ffwll.ch>
Date: Wed, 09 Dec 2026 13:37:51 +0200
Message-ID: <179681627134.87011.16250073802184723229@jlahtine-mobl>
User-Agent: alot/0.13.dev2+g40c57d620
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
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Quoting Christian K=C3=B6nig (2026-12-09 11:05:17)
> On 12/8/26 17:37, David Hildenbrand (Arm) wrote:
> > On 12/8/26 17:28, Christian K=C3=B6nig wrote:
> >> On 12/8/26 17:02, Simona Vetter wrote:
> >>> On Mon, Nov 30, 2026 at 03:26:53PM +0100, Christian K=C3=B6nig wrote:
> >> ...
> >>>>
> >>>> Yes, I agree as well.
> >>>>
> >>>> The core point is that David Hildebrand just recently restricted the
> >>>> vm_ops->access() rules which also results in more ttm_bo_access()
> >>>> restrictions.
> >>>>
> >>>> The problem is now when you access the buffers from the GPU point of
> >>>> view and using the HW/driver specific security rules instead then you
> >>>> are bypassing all those SW checks again.
> >>>>
> >>>> I clearly see the use case as well why you want to do that, I'm just=
 not
> >>>> sure if core memory management people will also agree.
> >>>>
> >>>> Adding David Hildebrand to comment.
> >>>
> >>> Since it took me a while to dig out what exact discussion this is
> >>> referencing, here's the link:
> >>>
> >>> https://lore.kernel.org/all/20261112-access_shite-v1-5-988a5c470db2@k=
ernel.org/
> >>>
> >>> I haven't dug into the entire thing entirely, but I think as long as
> >>> drivers use the core remote-access helpers we should be fine, no matt=
er
> >>> how/what core-mm changes with the exact access rules. But alternative=
ly
> >>> just resolving the userptr range to the userspace address and letting=
 the
> >>> debugger do the access directly (with a syscall or proc files or what=
ever)
> >>> should be equivalent.
> >>
> >> The problem I see is what David has fixed is that the core helpers now=
 uses the restrictions from the VMA and not the ones the device sees.
> >>
> >> So for example it can happen that the debugger interface sees somethin=
g read-only but the device can write to it.
> >=20
> > Yeah, but that's usually a setup error.
>=20
> Unfortunately not, for an acceleration/GPU debugger some of those are act=
ually a perfectly valid use case.
>=20
> For example shaders and IBs are often made read-only by the application a=
fter compiling is done to catch accidentally modifying them. But debuggers =
still want to poke break points into them.
>=20
> The same is true for fence, end of pipe events etc... those are read only=
 by the application and written by the HW, but a debugger want to circumven=
t that to make it look like the HW has finished some processing for example.

And further, for GPUs we can make the GPU page tables
pages read-only independently on newer platforms.

So for userptr we have:

CPU VMA read-only, GPU VMA read-only
	=3D> Straightforward before debugger. However this
	   would be used for EU instructions which we want
	   to protect from accidental CPU or GPU writes after
	   compilation, but still need to allow debugger to
	   write breakpoints.
	=3D> I believe our challenge here is the CoW pages
	   shared with others in page-cache.
	   ptrace() and process_vm_writev() do solve this by
	   making a private copy of the page for the debuggee
	   process and writing to it via shadow mapping?
	   CPU VMA would remain read-only, ptrace just uses
	   own mapping to write to the now private copy.
	=3D> We can emulate this by using process_vm_writev() I
	   but there will be limitations (see the end).

CPU VMA read-only, GPU VMA read-write
	=3D> Goes to complex territory if the userptr was created
	   before mprotect()'ing the memory. Might work?
	=3D> This would be desireable for when CPU should
	   only be reading and GPU writing.
	=3D> I think alternatively this could be established by
	   creating a BO and mmaping + mprotecting it into CPU
	   address space. But that'll limit fopen() and mmaping
	   that, which is  also a desirable feature for future.

CPU VMA read-write, GPU VMA read-only
	=3D> For cases where GPU should only be reading
	   and CPU writing. I believe this works OK.
	=3D> We could allow debugger to bypass the GPU
	   page table RO flag as the CPU VMA is RW.

CPU VMA read-write, GPU VMA read-write
	=3D> The old and simpler times. No issues here.

Then we of course have the BOs where the memory is not
visible to CPU at all but may be backed on system memory.

Different GPU page tables may have different layouts in GPU,
there's no 1-to-1 address mapping with CPU addresses and the
GPU page table VMAs do not even necessarily fit to CPU page
tables. So mmaping() everything to CPU process VM is not option.

I think implicitly all BO backing storage is RW however
they could still be bound as RO to page tables:

BO, GPU VMA read-only
	=3D> GPU will not be able to write here.
	   There's no way to write via process_vm_writev()
	   as not present in CPU address space, only GPU PTEs.
	   Debugger should be able to modify to set breakpoints.
BO, GPU VMA read-write
	=3D> No way to access via process_vm_writev() as not
	   present in CPU address space, only GPU PTEs.

So we absolutely do need this interface for the BO memory access,
and I'm hoping to utilize the same interface for the rest of the GPU
page table contents to avoid races or exposing interface to query
userptr CPU VA from the GPU PTEs as that exposes information that
the executing GPU workload couldn't otherwise retrieve.

> > If your process does not have permissions to write, then the debugger t=
hrough
> > your process does not have permission to write.
> >=20
> > I'm hoping we won't have to hack around that.
>=20
> Agree completely.
>=20
> We already have uAPI like pidfd_getfd()/mmap() which can be used by a deb=
ugger to avoid read-only restrictions applications made to a VMA in a clean=
 and secure way.

Per Markus from GDB project, Ubuntu for example is moving towards only
allowing PTRACE_TRACEME by default. That means you have to launch the
application via debugger to be able to ptrace() it. You can't attach to
already running process.

Because process_vm_writev() requires PTRACE_ATTACH permission,
this causes the suggested process_vm_writev()/_readv() access mechanism
to simply not work at all on such systems.

Additionally, in order to use process_vm_writev()/_readv() for userptr
reads, we'll need to add a readback of the userptr VAs from the GPU PTEs
which we've so far been able to avoid. So to me that is a higher ASLR
concern.

And combining that with the race mentioned in the original patch here
as described by Mika:

+		 * Going through the task means the address space is resolved
+		 * from it on every access, and the task outlives its mm: after
+		 * an execve the same task carries a different address space,
+		 * and after the thread exits it carries none at all even
+		 * though the process and this mapping are still alive.

So even if the access is granted for process_vm_write() we
may still be accessing different memory than the GPU is
accessing due to such a race. I don't exactly fancy that we
can't trust the debugger to access right memory.

So in this light, I do see the GPU specific debugger access
pread/pwrite across GPU page-table as the best option in the
ocean of moderately bad options.

It is avoiding the race and it's also limiting the access to
contents of memory that can be reached via GPU page tables.

>=20
> It's just that I've now heard the argument from multiple directions that =
debugger people don't want to have a pthread dependency and when the HW can=
 write to some resource the debugger should be allowed to do so as well wit=
hout checking additional limitations.

I do understand the push-back to implementing the writes to pages that
would need CoW via this path. We could reject that for now, if the other
scenarios can be agreed upon from the suggested path.

> At least for AMD I will systematically push back on that because it just =
adds hacks.

From my perspective, it's the process_vm_write() that is a hack given
it's racy, requires to expose userptr VAs from GPU PTEs via IOCTL and
requires PTRACE_ATTACH which seems to trend to be disallowed in future.

Doing it in the kernel space, avoids the race, strictly only exposes the
memory contents (as the GPU would see it) not the VA (so no ASLR concern)
and is scoped to exactly just what has been bound to ppGTT, so no access
to all of CPU process memory is given. And the trend to use PTRACE_TRACEME
seems to highlight that's the safer path.

Regards, Joonas

>=20
> Regards,
> Christian.

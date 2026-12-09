Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C712606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 18:45:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=HsmCKSa4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9FFF2112549;
	Wed,  9 Dec 2026 18:45:34 +0000 (UTC)
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com
 [165.173.180.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 28667112549
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 18:45:28 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1796841924; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=MAT1S3kuRD5Kub/FLjI9CX+85Oz2khIFbkXBQaYBoNu2qfUVzxz38re4C4QKdeRB0Ruox/YBoDfaCLnK1ojPyWskN6cuuqJBoazlU5U6P66KNuz2k3wG0wBmR0oHdwIbe/PU1DGKqi4wv95UFPXwTmtrIpGFE+Kx9RVQwARwS5Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1796841924;
 h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=UCFNTYBfhXSv79R6c/u05ubv3wk3/4D98xey1roRQec=; 
 b=JDUH1RNGmd7vWnq70BMgBGhwPYFedtRN5iMxdKSbkA01ygx8mDZ5ZTMxOZemJY8PX9EsY+z3GTIgNt4vMMgbPHeBxmcyOW20hKkwuGzt05uTUB6VSqgXltAWYlJ0ZMtO76tJkoz5ipsfGX27jvFoyrvyN5/vHDqhkqwqZTbpXgY=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=deborah.brouwer@collabora.com;
 dmarc=pass header.from=<deborah.brouwer@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=HsmCKSa4h4ZnNf7+7cv1HyIt0qfQdxKsEXHn2cMVg2WLJHgm4OBnsipOIhAF9g6F5Y973+0SYqQi7rRqkIL+rg6rnoqJcOwuZlyWh62jsenuk9oqfoSTPXyW75jlVVf0zWZVnCRM3fViH5w/6x0RRFd6gQ+8KNvfRT9AYzSNubQ=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=UCFNTYBfhXSv79R6c/u05ubv3wk3/4D98xey1roRQec=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796841921791608.8629080080132;
 Wed, 9 Dec 2026 10:45:21 -0800 (PST)
Date: Wed, 9 Dec 2026 11:45:20 -0700
From: Deborah Brouwer <deborah.brouwer@collabora.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: Alvin Sun <alvin.sun@linux.dev>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>,
 =?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
 Tamir Duberstein <tamird@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>,
 Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
 Lyude Paul <lyude@redhat.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Johan Hovold <johan@kernel.org>,
 Sami Tolvanen <samitolvanen@google.com>, Ke Sun <sunke@kylinos.cn>,
 rust-for-linux@vger.kernel.org, dri-devel@lists.freedesktop.org,
 driver-core@lists.linux.dev
Subject: Re: [PATCH v7 00/10] drm/tyr: add VM and BO ioctl support
Message-ID: <axmhwE-xiVI4ZrBi@um790>
References: <20261122-tyr-ioctls-v7-0-3a2af624b992@linux.dev>
 <1103933C-C9A7-48C8-8890-449313716EB5@collabora.com>
 <bdcd1d986e007a67.1796804438@smtp.migadu.com>
 <DNGC4PLQMI18.39JYY9M09JURO@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DNGC4PLQMI18.39JYY9M09JURO@kernel.org>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/296.838.71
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 05:16:15PM +0100, Danilo Krummrich wrote:
> On Wed Dec 9, 2026 at 9:20 AM CET, Alvin Sun wrote:
> > I rebased the series onto drm-rust-next and it no longer builds. The DRM file
> > private data can't store a Vm anymore: Vm now has a second lifetime, the
> > MMU's resource lifetime ('iomem). It is an existential lifetime only
> > reachable through with_mmu(), so it can't be named in the pool's element
> > type.
> >
> > Danilo, you said the pool "can (and should) stay in the drm::File private
> > data". What did you have in mind?
> 
> Yes, I think you are hitting a constraint in the DRM core code.
> DriverFile::open() should receive Pin<&RegistrationData>, such that one can use
> with_project_ref(); patch in [1].
> 

Hi Danilo, thanks very much for your help with this.
By exposing the registration data as pinned, it makes it much easier to adapt
to the new self-referential design for TyrDrmRegistrationData as you've
demonstrated with your branch for Alvin.

Alvin, I tested Danilo's changes this morning and it is compiling and passing
igt tests. So hopefully you can incorporate this into v8.

Daniel, i'm not opposed to changing the ownership struct for groups and VMs,
but let's not make Alvin's ioctl series depend on that ownership change.
Let's do it as a follow up.

> With this your code becomes:
> 
> 	#[pin_data]
> 	pub(crate) struct TyrDrmFileData<'a> {
> 	    reg: &'a TyrDrmRegistrationData<'a>,
> 	    mmu: &'a Mmu<'a>,
> 	    #[pin]
> 	    vm_pool: VmPool<'a>,
> 	}
> 
> 	impl<'a> drm::file::DriverFile<'a> for TyrDrmFileData<'a> {
> 	    type Driver = TyrDrmDriver;
> 	
> 	    fn open(
> 	        _device: &TyrDrmDevice<Registered>,
> 	        reg_data: Pin<&'a TyrDrmRegistrationData<'a>>,
> 	    ) -> impl PinInit<Self, Error> {
> 	        // Project the fields together to preserve the relationship between the MMU's resource
> 	        // lifetime and the registration's lifetime.
> 	        reg_data.with_project_ref(|registration| {
> 	            try_pin_init!(Self {
> 	                reg: reg_data.get_ref(),
> 	                mmu: registration.mmu.get_ref(),
> 	                vm_pool <- VmPool::new(registration.pdev.as_ref())?,
> 	            })
> 	        })
> 	    }
> 	}
> 
> Alternatively, this can also be
> 
> 	#[pin_data]
> 	pub(crate) struct TyrDrmFileData<'a> {
> 	    reg: Pin<&'a TyrDrmRegistrationData<'a>>,
> 	    #[pin]
> 	    vm_pool: VmPool<'a>,
> 	}
> 	
> 	impl<'a> drm::file::DriverFile<'a> for TyrDrmFileData<'a> {
> 	    type Driver = TyrDrmDriver;
> 	
> 	    fn open(
> 	        _device: &TyrDrmDevice<Registered>,
> 	        reg_data: Pin<&'a TyrDrmRegistrationData<'a>>,
> 	    ) -> impl PinInit<Self, Error> {
> 	        try_pin_init!(Self {
> 	            reg: reg_data,
> 	            vm_pool <- VmPool::new(reg_data.pdev.as_ref())?,
> 	        })
> 	    }
> 	}
> 
> And then in vm_create() you can do the same thing.
> 
> 	let ret: Result<u32, Error> = file.inner_with(|pfile| {
> 	    pfile.reg.with_project_ref(|registration| {
> 	        let vm = Arc::pin_init(
> 	            Vm::new_for_user(
> 	                pfile.reg.pdev.as_ref(),
> 	                ddev,
> 	                registration.mmu.get_ref(),
> 	                &pfile.reg.gpu_info,
> 	                UserVaRequest::from_uapi(vmcreate.user_va_range),
> 	                pfile.reg.coherent,
> 	            )?,
> 	            GFP_KERNEL,
> 	        )?;
> 	        let user_va_range = vm.layout.user.end;
> 	        let id = pfile.vm_pool.add(vm).map_err(|e| {
> 	            e.vm.kill();
> 	            e.error
> 	        })?;
> 	        vmcreate.user_va_range = user_va_range;
> 	        vmcreate.id = id;
> 	
> 	        Ok(0)
> 	    })
> 	});
> 
> As Daniel mentioned in his reply, I'm also working on helpers that interact with
> a generalized collection type for objects managed through ioctls; this should
> simplify things a bit too.
> 
> You can find a (clanker assisted) rebase of your series in [2].
> 
> Thanks,
> Danilo
> 
> [1] https://lore.kernel.org/dri-devel/20261209161032.1613851-1-dakr@kernel.org/
> [2] https://gitlab.freedesktop.org/dakr/linux/-/tree/tyr-for-alvin

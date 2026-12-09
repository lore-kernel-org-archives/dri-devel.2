Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F1EE606A339
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:16:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCol5HHj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 910FB11241C;
	Wed,  9 Dec 2026 16:16:27 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EC0D911241C
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:16:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 91CF241652;
 Wed,  9 Dec 2026 16:16:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34F7B1F00A11;
 Wed,  9 Dec 2026 16:16:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796832981;
 bh=C5tElYGkpQZbtPrrLkPRCUJCQH5DxjLpuQdOLYDwgkQ=;
 h=Date:Subject:Cc:To:From:References:In-Reply-To;
 b=CCol5HHjSdCxbxZtgunGV8iVhSGdupH1DYaGWDYgYsppS4BJM6rF/U7x0DlogeVnF
 41zWfOZGwKjB4f5P49zoV+D2kMQDUtxw8l8GXjxJBx+e1mjppOhWdeROzWGoOWl0Z0
 IJQw5lAsJP8T4G2W1X6+nxvt3AGhDAtktRKddRcD4JwKs4DIV5tVEwRiKzDwGsx+Hi
 66GAnvdxi0apem10a809S1/TybdfVCsui9s1x2D48YP/mbNV1irtDcI9BE8UB0uCkL
 ybUFnoZ/ewzey/2ps9aSd8NPGX2BLTsrR9hJjPESLv7QyQEtCArX5mxlKkt/Kaho57
 B3bxfOJbL1ZaQ==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 17:16:15 +0100
Message-Id: <DNGC4PLQMI18.39JYY9M09JURO@kernel.org>
Subject: Re: [PATCH v7 00/10] drm/tyr: add VM and BO ioctl support
Cc: "Daniel Almeida" <daniel.almeida@collabora.com>, "Deborah Brouwer"
 <deborah.brouwer@collabora.com>, "Miguel Ojeda" <ojeda@kernel.org>, "Boqun
 Feng" <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Benno Lossin"
 <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "Trevor Gross" <tmgross@umich.edu>, "Tamir
 Duberstein" <tamird@kernel.org>, "Alexandre Courbot" <acourbot@nvidia.com>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, "Lyude Paul"
 <lyude@redhat.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>, "Johan Hovold" <johan@kernel.org>,
 "Sami Tolvanen" <samitolvanen@google.com>, "Ke Sun" <sunke@kylinos.cn>,
 <rust-for-linux@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <driver-core@lists.linux.dev>
To: "Alvin Sun" <alvin.sun@linux.dev>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261122-tyr-ioctls-v7-0-3a2af624b992@linux.dev>
 <1103933C-C9A7-48C8-8890-449313716EB5@collabora.com>
 <bdcd1d986e007a67.1796804438@smtp.migadu.com>
In-Reply-To: <bdcd1d986e007a67.1796804438@smtp.migadu.com>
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Dec 9, 2026 at 9:20 AM CET, Alvin Sun wrote:
> I rebased the series onto drm-rust-next and it no longer builds. The DRM =
file
> private data can't store a Vm anymore: Vm now has a second lifetime, the
> MMU's resource lifetime ('iomem). It is an existential lifetime only
> reachable through with_mmu(), so it can't be named in the pool's element
> type.
>
> Danilo, you said the pool "can (and should) stay in the drm::File private
> data". What did you have in mind?

Yes, I think you are hitting a constraint in the DRM core code.
DriverFile::open() should receive Pin<&RegistrationData>, such that one can=
 use
with_project_ref(); patch in [1].

With this your code becomes:

	#[pin_data]
	pub(crate) struct TyrDrmFileData<'a> {
	    reg: &'a TyrDrmRegistrationData<'a>,
	    mmu: &'a Mmu<'a>,
	    #[pin]
	    vm_pool: VmPool<'a>,
	}

	impl<'a> drm::file::DriverFile<'a> for TyrDrmFileData<'a> {
	    type Driver =3D TyrDrmDriver;
=09
	    fn open(
	        _device: &TyrDrmDevice<Registered>,
	        reg_data: Pin<&'a TyrDrmRegistrationData<'a>>,
	    ) -> impl PinInit<Self, Error> {
	        // Project the fields together to preserve the relationship betwee=
n the MMU's resource
	        // lifetime and the registration's lifetime.
	        reg_data.with_project_ref(|registration| {
	            try_pin_init!(Self {
	                reg: reg_data.get_ref(),
	                mmu: registration.mmu.get_ref(),
	                vm_pool <- VmPool::new(registration.pdev.as_ref())?,
	            })
	        })
	    }
	}

Alternatively, this can also be

	#[pin_data]
	pub(crate) struct TyrDrmFileData<'a> {
	    reg: Pin<&'a TyrDrmRegistrationData<'a>>,
	    #[pin]
	    vm_pool: VmPool<'a>,
	}
=09
	impl<'a> drm::file::DriverFile<'a> for TyrDrmFileData<'a> {
	    type Driver =3D TyrDrmDriver;
=09
	    fn open(
	        _device: &TyrDrmDevice<Registered>,
	        reg_data: Pin<&'a TyrDrmRegistrationData<'a>>,
	    ) -> impl PinInit<Self, Error> {
	        try_pin_init!(Self {
	            reg: reg_data,
	            vm_pool <- VmPool::new(reg_data.pdev.as_ref())?,
	        })
	    }
	}

And then in vm_create() you can do the same thing.

	let ret: Result<u32, Error> =3D file.inner_with(|pfile| {
	    pfile.reg.with_project_ref(|registration| {
	        let vm =3D Arc::pin_init(
	            Vm::new_for_user(
	                pfile.reg.pdev.as_ref(),
	                ddev,
	                registration.mmu.get_ref(),
	                &pfile.reg.gpu_info,
	                UserVaRequest::from_uapi(vmcreate.user_va_range),
	                pfile.reg.coherent,
	            )?,
	            GFP_KERNEL,
	        )?;
	        let user_va_range =3D vm.layout.user.end;
	        let id =3D pfile.vm_pool.add(vm).map_err(|e| {
	            e.vm.kill();
	            e.error
	        })?;
	        vmcreate.user_va_range =3D user_va_range;
	        vmcreate.id =3D id;
=09
	        Ok(0)
	    })
	});

As Daniel mentioned in his reply, I'm also working on helpers that interact=
 with
a generalized collection type for objects managed through ioctls; this shou=
ld
simplify things a bit too.

You can find a (clanker assisted) rebase of your series in [2].

Thanks,
Danilo

[1] https://lore.kernel.org/dri-devel/20261209161032.1613851-1-dakr@kernel.=
org/
[2] https://gitlab.freedesktop.org/dakr/linux/-/tree/tyr-for-alvin

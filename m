Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20FA1606A339
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 16:33:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F3n7GtjN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 89AD810EE10;
	Sun,  6 Dec 2026 16:33:10 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F221610E28F
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 16:33:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1A0B660EE8;
 Sun,  6 Dec 2026 16:33:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 116121F0092B;
 Sun,  6 Dec 2026 16:33:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796574782;
 bh=JZ64t+TCbFIgBIfpRk49xKbOpNnDq0m1vplktqY7/38=;
 h=Date:To:From:Subject:Cc:References:In-Reply-To;
 b=F3n7GtjNE1JG9jFrkA3gLhljcg3uNPqBE9PewUIX8Zc9Dg+sqWac40om1kRlTMlLM
 dY54rsoWbXgCCIDVgA4oWYv4HwWxyl0PdZ2Pc8Qcg1mLtXvUun0zEUofpoZdlJ8XED
 GNFhPDVl1mOoYh64I7QXr6GcnsESmbBo6EzLmefuVlqUpDVowXxjt+p2bWBwGABjgT
 VrAD4ef272cZFeWahtomeBNAmQ42bHukSfpq1Mnojah6o6vo8/YrImNa+TtUbjSxE1
 Kn056/lyOuxGjeX2wK+y7vJm7lgmnRHf8B3P8C5730aYlKceFPBmveRWFsT9FRuEmT
 HOapAPrnXPEkg==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 06 Dec 2026 17:32:59 +0100
Message-Id: <DNDSLVVDMW6B.L7Y9C4EZ5EY9@kernel.org>
To: "Dave Airlie" <airlied@redhat.com>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH v4 2/2] nova-core: only bind to GPUs when explicitly
 requested
Cc: <sashiko-reviews@lists.linux.dev>, <sashiko-bot@kernel.org>, "Lyude
 Paul" <lyude@redhat.com>, "Alexandre Courbot" <acourbot@nvidia.com>,
 <dri-devel@lists.freedesktop.org>, <nova-gpu@lists.linux.dev>, "Gary Guo"
 <gary@garyguo.net>, "John Hubbard" <jhubbard@nvidia.com>
References: <20261203-nova-nouveau-gsp-v4-0-eb3e5e111968@redhat.com>
 <20261203-nova-nouveau-gsp-v4-2-eb3e5e111968@redhat.com>
 <sashiko-outbox-247156@kernel.org>
In-Reply-To: <sashiko-outbox-247156@kernel.org>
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 3, 2026 at 5:37 AM CET, sashiko-bot wrote:
>> diff --git a/drivers/gpu/nova-core/Kconfig b/drivers/gpu/nova-core/Kconf=
ig
>> index 2e11e46c99c76..a6d8797d245ce 100644
>> --- a/drivers/gpu/nova-core/Kconfig
>> +++ b/drivers/gpu/nova-core/Kconfig
>> @@ -30,3 +30,24 @@ config NOVA_CORE_SELFTESTS
>>  	  logs its failure and lets the probe continue.
>> =20
>>  	  If unsure, say N.
>> +
>> +config NOVA_CORE_BIND_GSP
>> +	bool "Make nova-core the default driver for GSP-capable GPUs"
>> +	depends on NOVA_CORE
>> +	default n
>
> [Severity: Medium]
> As reported by Danilo Krummrich on v2 [1], should NOVA_CORE_BIND_GSP depe=
nd
> on DRM_NOUVEAU !=3D n && NOVA_CORE !=3D n instead of only NOVA_CORE?

Or just

	depends on NOVA_CORE && DRM_NOUVEAU

It would be annoying to have to remember to explicitly set this to 'y' even=
 if
CONFIG_DRM_NOUVEAU=3Dn.

> [Severity: Medium]
> As reported by Gary Guo on v3 [2], won't allmodconfig, allyesconfig, and
> automated distro config scripts that select y on new booleans force
> NOVA_CORE_BIND_GSP=3Dy despite default n?

I'm not concerned about allmodconfig or allyesconfig, and I don't think Gar=
y
brought this up.

However, he did point out that some distros force select 'y' on new boolean=
s
despite there default being 'n'.

I'm not sure I feel any responsibility for such a distribution, but we coul=
d
theoretically turn it around and add

	config DRM_NOUVEAU_BIND_GSP
	bool "Use Nouveau by default for GSP-capable NVIDIA GPUs"
	depends on DRM_NOUVEAU && NOVA_CORE
	default y

instead. Personally, I'm fine with either. If we keep it as is, I can add
&& DRM_NOUVEAU on apply.

>> diff --git a/drivers/gpu/nova-core/nova_core.rs b/drivers/gpu/nova-core/=
nova_core.rs
>> index 84f7778445926..0aaf4f6c07f83 100644
>> --- a/drivers/gpu/nova-core/nova_core.rs
>> +++ b/drivers/gpu/nova-core/nova_core.rs
>
> [ ... ]
>
>> +    pub(crate) fn check_bind_allowed(pdev: &pci::Device<Core<'_>>) -> R=
esult {
>> +        if crate::module_parameters::bind_gsp.value() {
>> +            return Ok(());
>> +        }
>> +
>> +        dev_info!(
>> +            pdev,
>> +            "Not binding to GPU; enable with CONFIG_NOVA_CORE_BIND_GSP=
=3Dy or nova-core.bind_gsp=3D1\n"
>> +        );
>> +        Err(ENODEV)
>> +    }
>
> [Severity: Low]
> As reported by John Hubbard on v3 [3], isn't this advice misleading on
> pre-Turing GPUs?
>
> PCI_TABLE matches all NVIDIA VGA and 3D devices, and NovaCoreDriver::prob=
e()
> calls check_bind_allowed() before identifying the chipset.  On pre-Turing
> GPUs, enabling bind_gsp still fails later with -ENODEV; a shorter message
> like "Not binding to GPU (bind_gsp=3D0)" avoids misleading users.

Same here.

> [1] https://lore.kernel.org/r/DN2OVF03FAL6.2EKLEYINW79YO@kernel.org
> [2] https://lore.kernel.org/r/DN3IDZ94G4NN.1FUTSE7B4G1ZK@garyguo.net
> [3] https://lore.kernel.org/r/95e63e66-1143-4c81-9206-68149ce00071@nvidia=
.com

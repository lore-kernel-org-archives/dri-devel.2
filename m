Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 651B6606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 16:26:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=noNJVWkl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D0CC410E690;
	Wed, 23 Dec 2026 16:26:19 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C4C8310E690
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 16:26:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9CFA1600F2;
 Wed, 23 Dec 2026 16:26:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3003F1F000D9;
 Wed, 23 Dec 2026 16:26:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798043172;
 bh=FUOi+fvbj/qvzwA557qnT5UR6ejTa4NWt23T6MD3zeI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=noNJVWklJ6qvBzAPuHQo5fvpYcPHmlGRl0zCyQT1CiXExHDjWHm6qz4Vqex1fYR4G
 vjN0UwZCdE5dYK821/2aaD/bSKkLFG7NCEIE0iUgCNHDDWNwKbyxgPsxTk7DbIFfk3
 XdPWfrp3JvKaiBtb1ZDfTsrm98FSLdhoiw1yN3VCqf6KlSDr51fN+Ob60CNHvGLy+g
 Nj2bIutOtSc6nfpzg5v/paPpjTxPXNiQGXFA1u0oC+oQm822oAlo+lsZroNEf/XfX6
 S0iZXmZ7zD72mGzVKx8m8fLB+JVd0sM7iKNxGfPgUtC3rlLThe6ypWHwWUIYCTwesQ
 DoRVioXeknDYw==
Message-ID: <sashiko-outbox-286398@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 10/10] scripts/gdb: Decode compressed stack depot frames
To: "Matt Fleming" <matt@readmodwrite.com>,
 "Andrew Morton" <akpm@linux-foundation.org>, "Marco
 Elver" <elver@google.com>
Cc: "Alexander Potapenko" <glider@google.com>,
 "Andrey Konovalov" <andreyknvl@gmail.com>, "Dmitry
 Vyukov" <dvyukov@google.com>, "Oscar Salvador" <osalvador@suse.de>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Harry Yoo" <harry@kernel.org>,
 "Hao Li" <hao.li@linux.dev>, "Christoph
 Lameter" <cl@gentwo.org>, "David Rientjes" <rientjes@google.com>, "Roman
 Gushchin" <roman.gushchin@linux.dev>,
 "Catalin Marinas" <catalin.marinas@arm.com>, "Maarten
 Lankhorst" <maarten.lankhorst@linux.intel.com>,
 "Maxime Ripard" <mripard@kernel.org>, "Thomas
 Zimmermann" <tzimmermann@suse.de>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, "Jani Nikula" <jani.nikula@intel.com>, "Jan
 Kiszka" <jan.kiszka@siemens.com>, "Kieran Bingham" <kbingham@kernel.org>, "Omar
 Sandoval" <osandov@osandov.com>, "Caleb Kan" <calebkan1106@gmail.com>,
 linux-mm@kvack.org, kasan-dev@googlegroups.com,
 dri-devel@lists.freedesktop.org, kernel-team@cloudflare.com
In-Reply-To: <20261222162451.986282-11-matt@readmodwrite.com>
References: <20261222162451.986282-1-matt@readmodwrite.com>
 <20261222162451.986282-11-matt@readmodwrite.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 16:26:10 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scripts/gdb: per-frame flags read and _stext eval in
  stack_record_entry()
--

commit 64e8844239115d93094da79329ca9586c5ed07db
Author: Matt Fleming <mfleming@cloudflare.com>

scripts/gdb: Decode compressed stack depot frames

This commit exports STACK_RECORD_COMPRESSED to the GDB scripts and updates
stack_depot_fetch() to decompress compressed stack depot frames using
&_stext.

> diff --git a/scripts/gdb/linux/stackdepot.py b/scripts/gdb/linux/stackdep=
ot.py
> index aaa18af25cd12..49927f03baf47 100644
> --- a/scripts/gdb/linux/stackdepot.py
> +++ b/scripts/gdb/linux/stackdepot.py
> @@ -20,6 +20,17 @@ def help():
>      gdb.write("Unrecognized command\n")
>      raise gdb.GdbError(t)
> =20
> +def stack_record_entry(stack, i):
> +    if not int(stack['flags']) & constants.LX_STACK_RECORD_COMPRESSED:
> +        return int(stack['entries'][i])
> +
> +    # Mirror depot_frame_decompress().
> +    payload =3D int(stack['compressed_entries'][i])
> +    if payload & 0x80000000:
> +        payload -=3D 1 << 32
> +    stext =3D int(gdb.parse_and_eval("(unsigned long)&_stext"))
> +    return (stext + payload) & 0xffffffffffffffff
> +
>  def stack_depot_fetch(handle):

[ ... ]

> @@ -48,10 +59,10 @@ def stack_depot_fetch(handle):
>          pool =3D stack_pools[pool_index]
>          stack =3D (pool + gdb.Value(offset).cast(utils.get_size_t_type()=
)).cast(stack_record_type.get_type().pointer())
>          size =3D int(stack['size'].cast(utils.get_ulong_type()))
> -        return stack['entries'], size
> +        return [stack_record_entry(stack, i) for i in range(size)], size

[Severity: Low]
Can stack['flags'] and &_stext be evaluated once per record instead of on
every frame in stack_record_entry()?

stack['flags'] is constant for a stack_record and &_stext is invariant for
the kernel image, so reading flags from target memory and re-parsing &_stext
in the per-frame loop repeats that work for every entry.

Bulk callers such as lx-dump-page-owner invoke stack_depot_print() for every
allocated PFN, which amplifies the extra target reads and expression parses,
especially over remote kgdb or QEMU gdbstub links.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222162451.9862=
82-1-matt@readmodwrite.com?part=3D10

Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CEAE606A330
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=obJ2MIYE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A8C9210E55E;
	Fri,  4 Dec 2026 08:30:03 +0000 (UTC)
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com
 [209.85.221.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 44920112D7E
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 08:29:57 +0000 (UTC)
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4a32576da88so353833f8f.3
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 00:29:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796372996; cv=none;
 d=google.com; s=arc-20260327;
 b=k1PfAnkMQruFG8MjlXwVx8SEhVF5N2E/c4k4EkWurHjAYz8OWb1Iqu48GUPkeot8K0
 6P0zvOnU7XY3Lc4c27BHPp6V1dUuo/Gbcaup2vNyR2DeNk4lJ6+q1Q3TowWIJzPgzxMG
 4RGkEcT+RznUUnP7A4iN10zxBw5FJ1Fh4usvTpBMateVFr3KFw6qGG9YQt7Dbfc/aApw
 BDZUdikOHeMvyP1BI383yft8lYnOhcSb9qYclDXgq0GaxuYLTX5XEzTICvmnm+AYD2Sc
 XXGvMqOS13Av8n6aAtOoIqr3WjOPjTAGJlzGk3gmGwqTm8lgHNk2NEcdXDAAoNcYFVhZ
 zxAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=BDztYbhwEHn5vPfqbWKsPXiRP/DWDblAfDOM4qBIJzY=;
 fh=YrbLIEPpIHjXtdF09ewh31WTIEFo9J9Tmh3D0ip2DN4=;
 b=qZ6L/+v83MCtBbRJVTMwVd3DFCtT7zUTAuqgl7Dx3E0d7UNK8D+5/Vpco6kw5FXM/b
 MfOFj+Ij7lliVnW3qZRW5Oxkw3FmC90hLqSmmLwsUJU/8Q2bgePutcmVrY4xrGzkG2Cc
 gyO3aC4vBaILH64lT9bFJBymZQ3TremPSrEVC0ue7VXnCCj5LS4t5z/p3MeAAegc3P+i
 Awyc0QP/lM6QWI6QhBXVXB56lcjGTHtEaZ8m5asyZdUSjh42q6MyQAbcm14J/XiVc7Na
 5JUBh6NeprJP5ZW8JTMjw+tVIaesLliPeZxi4zKUgCtNO/qYHNSFRBX/l7Xj2Bi9HEoz
 +8Pw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796372996; x=1796977796;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=BDztYbhwEHn5vPfqbWKsPXiRP/DWDblAfDOM4qBIJzY=;
 b=obJ2MIYEwS0M5RYrBbyXpKTsuwJz7XB+mRAers0hb51RPjwcmBRA1gXhhJKTcrQ+lP
 GVnr8zOPKioLxLg2AxP0dlT8Ip/XtyxEimDbpqzCEil+lBbcXjX0UPMc9ShAtRJuGUwK
 Djo2/YTkUXJ5mlDn65iTBXcIYq4vKoYAh5P1zPcuoO+VUbhSwFo+4fgeDJh8dNw0t7LD
 J/c/IOYMd6Hamyb0/p0x7euZOOH2TybivNqakGan9u/1qkT8U64AT5IgVnf1Lo1z/rTO
 5FkuEvOeM6sYaqBJwejs1M8vBWPBFaqD9h7CgkdZ2eWyaBmeoogvFAa/voJd2nOAz54Z
 hTzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796372996; x=1796977796;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=BDztYbhwEHn5vPfqbWKsPXiRP/DWDblAfDOM4qBIJzY=;
 b=Z/dbK+kzmBmKIvv5tz+5DlpAgUjG1Kqxif54Hq18H/JqrXEjwDJqgI5VSw5GcU2hb/
 q6tg/AhtrQIvS46+biHRukpKvHosvNnNSYHBb7i9b8PvTYSXSNlmtzMzAg2SuV/Y6P7O
 FXt1/XSO7H9r8IY0kpPiRnj/8K2suRsEz+uO9e7rY5JOJ9grtgDoNi7KFsWQf4y0Lv+s
 tKRlBRGFsJibdFT2ArkyMHBBvaSnCxCQ0JSwKJYG4NjWl9h4a7a04XBUFmDNZeBwVaMQ
 VaYAmFW9CayzRqmO3f1HesnldFOmH4QGwyp1BizGmFx0NYviDjjMJDJzLbEPXoJw3c92
 QI+g==
X-Forwarded-Encrypted: i=1;
 AL+hErFjvTcgxO542g/cIU/dZ6B69bvKes7v3vC218gYfXjsi3fp4+RKN7LFAIajIunQxF2WZeLKdSOfJ3g=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+fSouo/vRDyMYF9m893aidKIhilZrDbDIAegS82weGukZkMAUL
 MM0Ur6Rc+WQvTnURha3diqNjkvyYbAR2zhpJULRDbZS9rUIL+KIfajEqAMO3+eny4Ej+bcH0pLS
 ooPb4DR8/nTVovvRegHzrcq+B0MFFxJ8FZAq32vhH
X-Gm-Gg: AZFdTZe/UQTJA3U3i5GJ63ry+JtjINtZ85b//rgH2mGdezZXor0fIwL7lK/4lsNnwnn
 52AHA+1fkHBV/SzX3J589hVsQnh9WkqTiGNXPiTU0yPy0dTJ3XxwQPNuNQDCEmYKwtKLbiTOnAw
 5ocombkgYK/r/eUiLp/kFvJP9yzCIbVVjnM6Sh1dD6p7vOfejKE2KfgD18icKIx6cDLu6DgfGGL
 2PDZVYL/oBtetJ5qko+nUn2UQ+digin5LdYTl30wfD2+BMLz9CEzzmROiR9mguIRbOMs3gOQLLg
 uhw07HoZ9exX8wkKXpWD6Uh710lBoZnROmaE9xsiWHB1iMwbjV2v5jydnxVdPaX0TcMTjN74/Kp
 4hU+U3QH0ApACqS5zBfiaZtFZPEUIVdFOG09llQzhLhVzawAiUiWbm/+EmOiosEBvSbgT23ue63
 y0lUeNibI/NfzkYpmWo/XPXBg1r1gHrTAdJLk7OpV4zCMO
X-Received: by 2002:a05:6000:460c:b0:48e:7470:9e98 with SMTP id
 ffacd0b85a97d-4d1e9b1fabamr2357141f8f.39.1796372995193; Fri, 04 Dec 2026
 00:29:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261117-tyr-remap-2mb-v1-0-2a8efd4c8180@google.com>
 <20261117-tyr-remap-2mb-v1-2-2a8efd4c8180@google.com>
 <CAH5fLgjwOypVwBGaac100KiyCCwb+SqQU6Fz=CO98tJCd3zG4w@mail.gmail.com>
 <axJqZlh1WdkVO-Ua@8bytes.org>
In-Reply-To: <axJqZlh1WdkVO-Ua@8bytes.org>
From: Alice Ryhl <aliceryhl@google.com>
Date: Fri, 4 Dec 2026 09:29:41 +0100
X-Gm-Features: Aa3M54peI9wz7WQ8SL-_S4Tz5QzJBBkA5i_3cwcoU-WN5C4BZzWt2kJbV5_s2oc
Message-ID: <CAH5fLghurmUZSi85PKg8Jf3x+yjcMX+tiumrmxbm6tA3VYYRbw@mail.gmail.com>
Subject: Re: [PATCH 2/4] rust: iommu: pgtable: add iova_to_phys
To: Joerg Roedel <joro@8bytes.org>
Cc: Will Deacon <will@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>,
 Matthew Brost <matthew.brost@intel.com>, 
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>, 
 =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>,
 =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Robin Murphy <robin.murphy@arm.com>,
 Boris Brezillon <boris.brezillon@collabora.com>, 
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, iommu@lists.linux.dev, 
 Deborah Brouwer <deborah.brouwer@collabora.com>,
 Sami Tolvanen <samitolvanen@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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

On Fri, Dec 4, 2026 at 8:23=E2=80=AFAM Joerg Roedel <joro@8bytes.org> wrote=
:
>
> Hi Alice,
>
> On Thu, Nov 19, 2026 at 05:23:22PM +0100, Alice Ryhl wrote:
> > Joerg, Will, any objections to merging this through drm-rust-next?
>
> No objections.
>
> Acked-by: Joerg Roedel <joerg.roedel@amd.com>

Thanks!

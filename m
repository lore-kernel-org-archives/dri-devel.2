Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFA0D606A321
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:35:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PXJWsPuT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2F3BA10FF5F;
	Tue, 15 Dec 2026 14:35:28 +0000 (UTC)
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0AD4510EBCB
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 14:35:22 +0000 (UTC)
Received: by mail-dl1-f53.google.com with SMTP id
 a92af1059eb24-1b5cd9b3131so375575c88.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 06:35:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797345321; cv=none;
 d=google.com; s=arc-20260327;
 b=KQ48l3SVYDJ1Hxuc1OHu2ZcKCZ+nagm2bAcyf/ECoqvHJ7OedzYVaTYYCvYBjUcv4Z
 1UXAv7XCBRrvErxrlsE1NMVc0XZl+KtBUyCd7TX/Y4Wab955zDyrdpgwtsm7DOM7nTuM
 NzIGhaDS6g1o+TudEyqyseNbgcXdh4uLbloVM8EeotWpJCjpCHGIot/xsj9ByGz3gxWi
 eSoGbjqY5b2rDbplt5ldQl1w/J9Z48xQ7s6xywxq5aJ+kFWG/msF0TYigoLA3C3Jv+zQ
 O1VwxRUluWbWP6DHSAJQIN+vRaBYv4NU4d7I8TDSPkGxnXAhgJc+QSdBAHXxNzQwafda
 ycmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=+AEoK2Gm0GbSXVgVjZxrwiKSEybcNxQhf5mqdkUFxJk=;
 fh=tpsojJQhavtjakG/GK26FBwm7BeFXWLfOFfxT/rvSsg=;
 b=rC+u+w+0YrHXVukz/kOt7I8mfdtrMqxonzdq2Iw1xswcry7CbLa9BCMbmkLjB6EOFh
 67NhdMLABzc06YUoVjPeYh9cS/CY5JdM4x3ttwr6eVGEhageSYjj3ZpHFox0ZnQjlc+V
 Z1Vji9xyqZq1vyis/T9OGvbBMD4Cpv+5N8IQChAUnFTMlwXoGw/7HmbaIaobIfOtAcB6
 +tRkVWeULJvB5KLWBAU+3E/7QOwkpvHadGTpfoF7O6/S6jASJzO0jMXcevN5Tk2LZith
 BHYLQfN5FknqDydM8LNSZwE4s27uBGq5wzb8YFXHjZQU++Y9LLv/yXZmWN/syb78JpPF
 hN/w==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797345321; x=1797950121;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=+AEoK2Gm0GbSXVgVjZxrwiKSEybcNxQhf5mqdkUFxJk=;
 b=PXJWsPuTnDdpZ8UCU4/nHYkL8F9c99ocZkiUVZgxD8hz+y2pe6BVFB90xc1eSoSWAQ
 y06hj69tcxDib7puDZ+oHeUd1Zjtcv6X+U8iJKZcJQ8K15hV5iDvDvO56KlqAZqvSFUZ
 X4NLkXUYlIblz3rbwbhLDcrLcYwhy/C/6VZbiG/wFv2AWoGPDn0eq2FNeXtLm5EAlKlc
 hz3QUcPY3kzJoHGIPggPA3DqNWRln9tKOtB3l4hiag60+m2IEOMuDXNqw4Mdndfb9AWN
 px5aIWDglqi3DfuQahQE/8CBZYkckrvvNUPFoT4ROneN+uK3+ERoPmp/xMEaY+dT9lmQ
 juiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797345321; x=1797950121;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+AEoK2Gm0GbSXVgVjZxrwiKSEybcNxQhf5mqdkUFxJk=;
 b=Ahk2/mQ5p51adFB//cDZpQ9jJsmwNTNZBIXTfuB275fnRyPqAD6I6hBZrd4p8WQSh/
 JwIYj+8y6fe2jCVioTLqqdtx6fsFrsfcbqGJ8S8hKQPPlcrb9LJBC0864AsPbgMRetgn
 GvApImIwzDFSJ0Z9St6fBKvxzkv/cOEubM0D+Drn9vErH3lP3rgaCvI3s5iUqwi4J93J
 xvwgXz3iaaZiIfdk/wqJ6nRLH/eLhwwf8cFwFNhZVlJ9R4TEsjvEZIY2lR0VRJ+Uk8A9
 SJA3Ne5qmRT2WcnWLZjxp4rL+p/kO2qsagGl2GM8zyddSVZur+rzI1Fmb0PwZjWHZ4bI
 vLtQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHIlfzn4aBzftkFOjl1UqTSVQAJnBixv5bC5cMAdOfIkKVQhRV8Bu2P8nfVBVzQaRylt8KSqiF/jZs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH/za0kV79BAxFEEa1MoI7yBOA/PTwNirK2M4ZJhJFcMBQDJCol
 8HrChDM6/0Jv8Ngqf/ro/QiJ0AZQ07SU6AZj9sIKfpvc+RgbEGo1IwWra5nPAVN/VtJI05uv0hK
 QMhrj3g5aqp1xKB+Hkkrfo82SQ9bHEwK7a/NmDEdT
X-Gm-Gg: AZFdTZe+yRaG3JMlfurpgzRVbnfzQhCs4uDufCVB/6TOrhJPF0IkHY+WlPPW2en7FgR
 DB/NjB59nLvS6wEiMc4GwzPRURJb0A3dsSL1+gWlvKofvvH0cUCPBq+kute9XkKjTqHtT6fnnxU
 VtbiaRRJIkbFeP7fNF/9EoNno41zA9KCpNrqLyOE0PmGCoN1A7TpHxT4NqyulXuz8BkobC3QO2D
 HdOBRax1qx/Ouyg7mqVMJxBHVu0DXRWVAVDc+IjITgh0FQUnAmoo+o61lKwQ6seUIG/mdxBYgt3
 ZAymDgfyS7bk9Z9fWsRgYQjkqVTI29Ai6dv794VVXFZa/pvjbR3BJsOW/kDMSJAKWMGIsCU9/UG
 kbN+kdYfNX0YO5gF4wc4E6JZwT96nP1xMCGcPpe3A+HtmkkbILZAcQiMPu0gmvNGu42bwlUaDto
 zcUFgms7Tmr3Qd
X-Received: by 2002:a05:701b:430a:b0:1b6:1917:4c98 with SMTP id
 a92af1059eb24-1b7860037f6mr1799693c88.11.1797345320265; Tue, 15 Dec 2026
 06:35:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207133807.3175503-1-matt@readmodwrite.com>
 <20261207133807.3175503-3-matt@readmodwrite.com>
In-Reply-To: <20261207133807.3175503-3-matt@readmodwrite.com>
From: Alexander Potapenko <glider@google.com>
Date: Tue, 15 Dec 2026 15:34:43 +0100
X-Gm-Features: Aa3M54phCh2u7D2sTbK8r9j_9ZT7UdCaf1jEEckiyYyyfOsp51MMxqszJKj2Shc
Message-ID: <CAG_fn=U+4jFkDWbr5bcY3vUCR=VetGF+wdFSTd+yvoUNoPxARA@mail.gmail.com>
Subject: Re: [PATCH v5 02/10] stackdepot: add caller-owned stack trace fetching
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

On Mon, Dec 7, 2026 at 2:38=E2=80=AFPM Matt Fleming <matt@readmodwrite.com>=
 wrote:
>
> From: Caleb Kan <ckan@cloudflare.com>
>
> stack_depot_fetch() returns a pointer to contiguous storage owned by stac=
k
> depot. That cannot work once a later patch stores compressed frames, so
> callers need an interface that copies the trace.
>
> Add stack_depot_fetch_into() to copy a complete trace into caller-owned
> storage. Leave the destination unchanged when it is too small, keep a zer=
o
> handle as a no-op, and document that callers must keep the handle valid
> while copying it. Warn and return 0 if a caller passes a NULL buffer, zer=
o
> capacity or a buffer that is too small for a valid handle.
>
> Unpoison the copied entries before returning them because
> lib/stackdepot.c is not instrumented by KMSAN. Add built-in KUnit tests f=
or
> exact and oversized destinations and zero handles.
> Later patches add tests for stack depot internals.
>
> Signed-off-by: Caleb Kan <ckan@cloudflare.com>
> [mfleming: reworded for compressed frames, WARN on undersized buffers]
> Signed-off-by: Matt Fleming <mfleming@cloudflare.com>

Reviewed-by: Alexander Potapenko <glider@google.com>

But Sashiko is right, the tests are worth skipping when stack_depot_disable=
=3Don

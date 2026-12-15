Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC73606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:32:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Zah3t2aU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 372AE10E368;
	Tue, 15 Dec 2026 14:32:00 +0000 (UTC)
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A226610E368
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 14:31:54 +0000 (UTC)
Received: by mail-dl1-f45.google.com with SMTP id
 a92af1059eb24-1b5d5df1f13so693315c88.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 06:31:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797345114; cv=none;
 d=google.com; s=arc-20260327;
 b=n0Erkm3xT+G1Mlh1MftvjliBUHlskUiRE+Oc1oqZpdprZ++J9cNXnQAmJHceEZmwbH
 4UvTwNCcrhao2AmkzeJx80vErCnVZzON3FIvbSbzRJHRaCVwak1uJN/XfZtjeVlKa3Lk
 wbE/8/iFjt+DdU7946tGYGq1aNAFY/K/VdB19dKuZaoPAUTng3p28LckYWA8ELHjhkp0
 evgszONgwBm7INRHdPeghlYvisE2Z8i+ttMN3pEt9TKak5sq5GkLhTxKThKIi94sr6Vp
 HUb7d/9q16PymC82i3IPNPlG0Nqx+opKQNAXBydhVH4ifHTdd/lRPvFG4ZCcDorI6OaO
 htVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=F32ykBLQjxYmTmJHjzEqGO0jXFCHoEpn6zJd52efFtA=;
 fh=/BQlsNcwIASe0MWyngCzJ1EgMGAa/bakFlbonc8zfiY=;
 b=OhRhiBMsh5YomUABRxrCXdught2pcz59AP6gGLt128JyKKEB/Swj41+TDxc5s8UdQi
 id+Z61l8ZABUQHBCTAs3GTcrH4WUsQxat9MAhnIRKV1lWi50FsiYw3BnnhwEuYvCCYp0
 cqpfPwLuaaQUqC+YFOQWZRi3yNg2bP3EmHPNH65RTXZwDpnF+NHly5xUwrZCe5CjaUae
 ZYR4okFhF7gvnOscH0Xxlkax0taegO1rdZu48M4Bbpt3+YY08BmdJPm7c0GdudNkUrMy
 RXrvh/J8SeDudokWX60c+Lwej8TX5tIwoghYZRYQJ5+JN2g9Ok/O+0IjU87ptligtgFv
 7pEA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797345114; x=1797949914;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=F32ykBLQjxYmTmJHjzEqGO0jXFCHoEpn6zJd52efFtA=;
 b=Zah3t2aUbeUgoVVkAQod0EIboGwOvfDVhpzWHcZ/nrWts1EqYLb/ADbKxjSg5kToil
 KLwQPUkwXdgiie0tt6toLLK02RYy8FIxCbZ/UnoDh9t5elmKTp4x6UdtVpuEtaJUgFNc
 nxnMfdhDM8/VVJLJgCT+GAx1FsXrqn3hrO6qEOotQKcXpTWD6SD8mMMId3DjMTLE6yUU
 dr0X/G4JDthu/FRYV2q56kNXSrRqtHQoh3urBnrjU4ro2qKZZ20CFznFaE/zwhV3zGQt
 hvp9LPqUoQHWRTD60fnIy8kS2RXhuYfg1Zpsj2yDUwn1nSuYb9xWkgYQyGE/n8bThBzN
 +mNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797345114; x=1797949914;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=F32ykBLQjxYmTmJHjzEqGO0jXFCHoEpn6zJd52efFtA=;
 b=0mgFW5knfmFseUzNZJ8/MZuxW44sJ0hoGxZ4zP1vl3UMW/XVsyBalyOoNmnZ2OhKtC
 DUobb1P0e6nVRYReMZE0khK6b/xG1aISM5oANxR/UFjkv5CQKcxOpdPZo3sjLltLYlDv
 uKhYbNwJje/ANvn0MuUaiH3ndfUFNrlQpAv77JlS4pTOXXPfHainu3/cHBnjZJQWSVCF
 V630VHw05fUQAjDLvD990JyFDeDWUxO7hAWS5YndlU9KqerUs//bQA3894if9jNh3sZt
 wGCUdMFbWtTcABYaG6VxxuOePCOWQq9pIPJXmAtiYZlKqLevV8BSKZFNzkNpGJmMnwlc
 cQ/g==
X-Forwarded-Encrypted: i=1;
 AL+hErGcQIkl1e3X1iZZ/WjbxM4Baka3/9tAx7C29G68+6knKdfyr6NMMkLDMVFMeuaT+IoacDwm2dwvlcs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFGf9GcVLlePR+bZ+7atS+flyRztI74783MJhaRiwmiHOyYZBhj
 cc3tSVU8LVYITRkOz4iZr3Z6F0f8s6TrG4j6pQvr1OttudDeBfmgPuoIVoRGDVxolt9kT99GY40
 Jf5Px5c0M7t+9w0paZ6inOwTZaLK1x8W2Y9L2AEdT
X-Gm-Gg: AZFdTZfZsKyaZCEERwhhve829A8hsGqXDQ5lvTeT8FA4Fgj1aKW7OD/WIVJir60k9O7
 eY9yayVkPBAUBj4vFVv64KwRGSxamuZhffteq+Pz3i8NewXdDdInWKin+G/RKqmOPsNAPOj6RX2
 ExjzGae0fsZqbLMXC4Q4PVAK9kZzWMGXEmfIzd9y6ACNdh+lyFgqVnMoOcJC3uQrpITx8cecAgM
 T1E7DZ2AtA9KVBwE7TFFt7yBC2gZLmPfJZu8uHdNItb3TOulhJleYdwPKCs69T/TJxpQ+BnhCAu
 GRHJg5QWxhP6e9tGih0G2hAlm2UFrpqfnnsrp3LRDhQKtc/57EQrW9lIc4qFsaxsgjjnJSV5Ows
 cKo2eNWqYk2fY5BMZ26T3eROO+KzyQHNITf7taUv4pemKMjfCb0D4+4xKbNWmxcuY0ctYOC1LF4
 mrJXHKr5QkWbSiVQ==
X-Received: by 2002:a05:7023:c9d7:20b0:1b5:8265:33a7 with SMTP id
 a92af1059eb24-1b783bf4b70mr2128636c88.17.1797345113047; Tue, 15 Dec 2026
 06:31:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207133807.3175503-1-matt@readmodwrite.com>
 <20261207133807.3175503-2-matt@readmodwrite.com>
In-Reply-To: <20261207133807.3175503-2-matt@readmodwrite.com>
From: Alexander Potapenko <glider@google.com>
Date: Tue, 15 Dec 2026 15:31:15 +0100
X-Gm-Features: Aa3M54oJC3S40WaqJsMUGGnxOORoUSXxZ4k5gSEXpJ5VMgnXnfxE3Qs7wat5z74
Message-ID: <CAG_fn=VT5wko6u=RDK=e8e5DKPXzhEk6ZMcgwriYuVu0DN3hQw@mail.gmail.com>
Subject: Re: [PATCH v5 01/10] drm/locking: Zero the contended lock backtrace
 buffer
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
> From: Matt Fleming <mfleming@cloudflare.com>
>
> __drm_stack_depot_print() prints its buffer with %s. If the GFP_NOWAIT
> stack depot save failed, the handle is 0, nothing is written to the
> buffer and drm_printf() prints uninitialized memory.
>
> Allocate the buffer with kzalloc() so a missing trace prints as an
> empty string.
>
> Fixes: cd06ab2fd48f ("drm/locking: add backtrace for locking contended lo=
cks without backoff")
> Reported-by: Andrew Morton <akpm@linux-foundation.org>
> Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
Reviewed-by: Alexander Potapenko <glider@google.com>

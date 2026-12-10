Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D019606A327
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:41:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=GCma1BQS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 944C71128C2;
	Thu, 10 Dec 2026 08:41:11 +0000 (UTC)
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com
 [209.85.128.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 815731128C2
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 08:41:05 +0000 (UTC)
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bc22955e6cso962305e9.0
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 00:41:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796892064; x=1797496864;
 darn=lists.freedesktop.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Uqjyr/NJrZSofmPUe7WFuA0eF9NQHgr/5/JVeQDcl2A=;
 b=GCma1BQSPYjmWdNOwwHXREFMwQcpyLMAnqpvE7vxZuBZ7fjnes2Q4j2GsOVQnQGgJk
 pEIb9Iijz+PWdI5AoFBRP3tlh1EcGz8dNcgLP7TsTsid5xlKyw8evZip7JHcOxDRswQE
 s2hlXK2DYrnJtAJht5v1qIO6Kgk9Pf7Swho1ubqH7XRqJ5CSgBnFPCCj8guf/lhd4IU4
 oYjfEYbi2SbN3tKcAqxxReieUCJROlMBdXkTlNkfGZXt5F8aexCtnyfHrUimH5bTJ6YR
 aZtMcF5XoAGZa8R+xPla5sP5/kBtYuIj0lgIhMMNLFzxb+FcOgVilWl8A1Xbp+b7PDdB
 Vh6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796892064; x=1797496864;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Uqjyr/NJrZSofmPUe7WFuA0eF9NQHgr/5/JVeQDcl2A=;
 b=tuDpNWj9gGzf1HatdNVhB861elHRR/8eBD2pNggmjIy0hoYaqfT1WDnHBlJc9lBzWF
 FTXpq/QPYZCIW2SVE+x6ZC+Wh6aiOzHNHHdrqgHQmRmXFL7iQI0n99cUXKzCM7PLE8hr
 5k7J/hKkaT+KE0AFKNly/m/kWuBbQXGxdGVRsfzR0hv89I17aBZ6RGH0SrkjHsfyv9qj
 rKv1Belc80H8bbcHj8EIhlDbjnlx2egW3pNT2XahUNPElIwQxtSPbpoTJ9IkB6tZtuXk
 jN1u4SKPqlLiVWZ+mFDywIYfbCVKGA7r8s9UyYSQKb3+fPrs1ELvhaZYDeuVpePWv2Wo
 iKAQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG2LXZn60FSBHqO9aBVqo8SG1GFH+NF/4KtLu315XY2MX5ahik9MCvh9CwbzwprJXf7lVqlyVqtC5A=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+DUMhm6G7m3h22LDvMpxm4t0ftf3yExO1R9ElKZrw5T9XmLtZD
 DBNCNVWhWbHe2FbGpVDdXfDdCDqfqZTRUn/LjYDAUg50F7gdrAZys4RmLdFL6eQrnEg=
X-Gm-Gg: AZFdTZefAbI1DwFIJdI6qYnHneexb0SKZj2vD+2RIGuy+eRc6AOr83SfSaBAHo2t2mr
 ix4uO6C9UcHmohmDEl8Xs7kHsBsEfAKCbOp3WqziWVz37rF73gz8SYHAccnFgqccyDXq+dN4AI9
 kLtPns6XyPsppIrk7t9DlRP9WS5cJnEBdKqzf5X72d57yQTI7FNJsCFVLrchyT8t/gnXN0FXh/d
 YG3u7l3BrpNg19kjKkkWXx2XhnkiLZa1Fa82h2ZUE+L0zOjgjWyh/xqvACW3A1tZg5EnIAl2i/5
 ZEADTmpENgDlcD1umPYHCtlpIrg6SGj+bVf8bTH8iKBvTgltPV7qL0tZP8Q/8qW6TtylV6N228r
 LyGXsaqAjdWiD5ytiPVG137+DPZaFaujwFkijNN067dhp7jd4HkRcrGtcm8Un6zR3D6qwgeE6sb
 6SnH45rtVfBulB3aWNnqgmfjFpY3OKibkO7+eDsl/6q8ZhsO3Zb6AvKpio1PxthmJBBTipYjdPb
 W+D+q9XBwkk7IUMed3mo7jawvseGkjCZGdwbBYBNyLGGtizVUHFM9tEE1kiGQj1dT7fle/lg+HQ
 rI5OBRZzfijnXfSishBEdQEFJqKgAKZYui0v3uFyq0bF91ms
X-Received: by 2002:a05:600c:c11b:b0:4a4:4d57:8487 with SMTP id
 5b1f17b1804b1-4bc0ed2f058mr70225935e9.5.1796892063402; 
 Thu, 10 Dec 2026 00:41:03 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc22d52ecbsm6314985e9.3.2026.12.10.00.41.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 00:41:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v7 5/5] rust: clk: add `ExclusiveClk`
From: Jerome Brunet <jbrunet@baylibre.com>
To: Daniel Almeida <daniel.almeida@kernel.org>
Cc: Maurice Hieronymus <mhi@mailbox.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Danilo Krummrich <dakr@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Michal Wilczynski <m.wilczynski@samsung.com>, 
 Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, linux-pm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-riscv@lists.infradead.org, linux-pwm@vger.kernel.org, 
 linux-clk@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <F2AFFAF9-6183-4A25-85D2-D0278241F016@kernel.org>
References: <20261209-clk-type-state-v7-0-98ad23e9dc4d@collabora.com>
 <20261209-clk-type-state-v7-5-98ad23e9dc4d@collabora.com>
 <DNGITYM44AOC.13HRWP5CDE3ZP@mailbox.org>
 <F2AFFAF9-6183-4A25-85D2-D0278241F016@kernel.org>
Date: Thu, 10 Dec 2026 09:40:54 +0100
Message-Id: <179689205427.3916230.10839602287104560653.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=808; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=mRbJQHdN0jYEN+1ouhXtqCbntdwQIegw00FrmEWRbCs=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNlSqdNK4lleWV+aZvlF9E7CNNV9b+KybtyWYVeTOFbKe
 //wrAuCHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZiI8H5GhuldJsUXz02Q3ryn
 mu0vv6py5EuWGZs/qG+eZWW7wEwr0o/hf7Tkmjx9jqVlElY1/n8Cd/csK7zzU5edlVWqaRHfQpk
 gTgA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-09 18:37 -0300, Daniel Almeida wrote:
> Jerome,
> 
> > On 9 Dec 2026, at 18:31, Maurice Hieronymus <mhi@mailbox.org> wrote:
> > 
> > On Wed Dec 9, 2026 at 7:58 PM CET, Daniel Almeida wrote:
> >> Based on a patch by Maurice Hieronymus.
> > 
> > Sorry, your question on v6 got lost in my inbox. I'm happy with the
> > Co-developed-by, so feel free to restore it:
> > 
> > Co-developed-by: Maurice Hieronymus <mhi@mailbox.org>
> > Signed-off-by: Maurice Hieronymus <mhi@mailbox.org>
> > 
> > If it goes in as is, the "Based on a patch by" line is fine with me too.
> > Thanks for carrying this forward.
> > 
> > Best,
> > Maurice
> > 
> 
> Can you add this on apply? This version came out today, a newer version
> would be spam imho.

no worries, I'll take it

-- 
Jerome


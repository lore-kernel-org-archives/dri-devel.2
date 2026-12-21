Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C08D606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 20:34:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RRTrW6mZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BD5D710EEA9;
	Mon, 21 Dec 2026 20:34:23 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B07B710EEA9
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 20:34:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797885256;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=146cXmHiZaDW/vUcCsoHwLz5neBkgiBAyPyvMjJ8kwM=;
 b=RRTrW6mZ6otq1c2QVcwVTwuNZefELYQkSRgOvEXGO+WBTN94nOJJiD2uzb3J12sYdDs1Fl
 razqzSbzM4SyPC7rmrBRU6ufTy9rA4QqgzwZiNAcYix993pD4NjddQdiyT5/A4OoQejKst
 SAnjCsSG5EOjPwAAbMPa5PpdDwqHnMg=
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com
 [74.125.82.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-90-Q0T5_SdwNhKrR8eN3mu7zw-1; Mon, 21 Dec 2026 20:34:14 +0000
X-MC-Unique: Q0T5_SdwNhKrR8eN3mu7zw-1
X-Mimecast-MFC-AGG-ID: Q0T5_SdwNhKrR8eN3mu7zw_1797885254
Received: by mail-dl1-f70.google.com with SMTP id
 a92af1059eb24-1383723dfddso106822c88.0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 12:34:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797885254; x=1798490054;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=146cXmHiZaDW/vUcCsoHwLz5neBkgiBAyPyvMjJ8kwM=;
 b=bf0dNdSEmsp2xatYSeZo9orgZ4BG3J192/NGGbf5EwsqjWRRWJk4Mi6+idQYMnNfSj
 sIgOzZB3pI5T1zQzmtNz1y/6oF+WroMpy4s1MURw9BnfG0Oaec3pqMx11htRdLEcXmUs
 1oNwN2GoOickxM7PqcwKGA/zW3P6sg6RfWMgoZmtIERYS8dM0AhftopijnG9ZBBc2Qr2
 bezkeUcX0+B5kHSo1hIj1NWubm2C+pZHP9itgIMJDH4ibRlkl83RfJTcwDZbeKv+Suy8
 AjSpIMJl8QZwOYR/+SM5gXe9VsFUHlFPyqOpX7kydHua7egp2RtEhtyMsZ0Cog2SU9+p
 R1rw==
X-Forwarded-Encrypted: i=1;
 AL+hErHFKA7eHoIRC/EIBMECUxnYt3Ni7iVOb2faLe5AGrGlm4OLcy/4y9UuqftRB7owRRibq0+78O/D+Wk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFF/wQYNHA10Np/9o3tqcwXX5kaTASIa/7nKOTXMgeS6ceC14Hm
 /ZwjB1uDak+j/KfpWA6NhI+VUEX9dBFrfXLu7u6ddOEf7qokNc1Mc7kXCb+f6rfyIu/Px201MTE
 CXSjddxD9dewioyA5MsU9w2UJXTcz5JOyGmCxD/KpuUfwLn0EtS4zL6Metmu4IvGpcC3tj/VhJT
 XsVKXKbdi1pecfc9qqttvllnY82Fj8gGZQIn1gjgoPv5e0
X-Gm-Gg: AZFdTZeixoygbbfsEgZcT+s0ertiGbct8X8XwE+KRN3c82mbCITsipqp2DNwp3EOI2d
 Mh+abwdvCDHVuHHdv1JUpm1x/5jPI+tyPsaL12o+lt00mqpYTPBHQh3bbLYEXRkfMg39DPZBKN6
 pnfbvs217gdFoKdI9pns3XZImhB17lwHcmeasELdai9OwR/werTtA6PzmJQ8cnqg7HY3LumDQ3E
 je2B08kkqUe/ezampZEcUXCWtg=
X-Received: by 2002:a05:7022:299:10b0:1b5:8f84:57c1 with SMTP id
 a92af1059eb24-1c1506ba29fmr7794202c88.21.1797885253591; 
 Mon, 21 Dec 2026 12:34:13 -0800 (PST)
X-Received: by 2002:a05:7022:299:10b0:1b5:8f84:57c1 with SMTP id
 a92af1059eb24-1c1506ba29fmr7794166c88.21.1797885253036; Mon, 21 Dec 2026
 12:34:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <ayk9fVtuh6G5pFE-@sirena.org.uk>
In-Reply-To: <ayk9fVtuh6G5pFE-@sirena.org.uk>
From: David Airlie <airlied@redhat.com>
Date: Tue, 22 Dec 2026 06:34:00 +1000
X-Gm-Features: Aa3M54prFSw20gjstvTku4oDJK9QuHuZJCoE4BjndP1BEOouov5ohMGEHjDgotc
Message-ID: <CAMwc25qZ+kBxVbpJFaHzDX6fFXPXo8BCast5OkBitHAa08s-EQ@mail.gmail.com>
Subject: Re: linux-next: build failure after merge of the drm-tip tree
To: Mark Brown <broonie@kernel.org>
Cc: Matthew Auld <matthew.auld@intel.com>, 
 Logatharshan Thothiralingam <Logatharshan.Thothiralingam@amd.com>, 
 Alex Deucher <alexander.deucher@amd.com>, Danilo Krummrich <dakr@kernel.org>, 
 DRI <dri-devel@lists.freedesktop.org>, 
 Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
 Linux Next Mailing List <linux-next@vger.kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: fKsdyHZe44PsR8WelYYMbs1bOrgl8aNmvmKfqVMV1E8_1797885254
X-Mimecast-Originator: redhat.com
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 12:54=E2=80=AFAM Mark Brown <broonie@kernel.org> wr=
ote:
>
> Hi all,
>
> After merging the drm-tip tree, today's linux-next build (x86_64
> allmodconfig) failed like this:

I don't think this problem is in drm-tip, but we get a silent merge
conflict when merging into Linus tree which has to be solved on his
end.

Dave.

>
> /tmp/next/build/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c:4664:13: error=
: redefinition of 'amdgpu_vm_flush_entities'
>  4664 | static void amdgpu_vm_flush_entities(struct amdgpu_device *adev)
>       |             ^
> /tmp/next/build/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c:4637:13: note:=
 previous definition is here
>  4637 | static void amdgpu_vm_flush_entities(struct amdgpu_device *adev)
>       |             ^
>
> Caused by commit
>
>    573316d8720c7 (Merge remote-tracking branch 'drm/drm-next' into drm-ti=
p)
>
> duplicating code from
>
>    1d54c8ddb6669 (drm/amdgpu: wait for queued user submissions at suspend=
)
>
> which is itself a cherry pick of
>
>    cf687ae9c658a (drm/amdgpu: wait for queued user submissions at suspend=
)
>
> both of which appear in history.  I have used the tree from
> next-20261218 instead.

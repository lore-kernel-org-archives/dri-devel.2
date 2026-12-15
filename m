Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65FD6606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:07:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bX9hmFDd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CFE5C10E01F;
	Tue, 15 Dec 2026 14:07:34 +0000 (UTC)
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com
 [209.85.221.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0123B10E01F
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 14:07:27 +0000 (UTC)
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4a32576da88so544409f8f.3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 06:07:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797343646; x=1797948446; darn=lists.freedesktop.org;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=VGTF8LMH0cgFff9FQMAZ3EfFViA+Xra6fhP49ep26KM=;
 b=bX9hmFDdl4CKmPTmonVdRFWnjlyLnMaTHmX9k1nU6cxq9RO441VGifrDeaMZCCawgF
 /98k3dOYZY1sO1WzDYCLoakCsp+D0zJOwFWbS96JhwSaJi+EupEcc8rW7Y5nk1WMH9Ho
 2XSp0Kr/oEsf2Gu8uYnfNv5pomtwVcVyz0BPeN8NiiygCJvQ/CAJWi/bbE+aIyHzBROQ
 frvR51JtKy5UqjPZoOYfZ6rBJzwWRNdr/rwuoYdZNau832yOWQn2zAVKI5cG23IxbNTL
 oHye2kQshgaxAD+AfqZ1qA/paadaRFYtYz+uHbPMX4gJ7AxOl6x9qHOALzUqzUG6N+Ln
 00Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797343646; x=1797948446;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VGTF8LMH0cgFff9FQMAZ3EfFViA+Xra6fhP49ep26KM=;
 b=swPyUsslHc+xZ3Lz0leKlk51N9ghOjyCFkuKLcwsGn45DUuTFNvCclzGxotgwaExmw
 sz8jUFHUnE+9HHGVoDvMCGfJhM8NBSZw+iLEiBBS1qdicnAbGiwAJrvDdvcO+6GjIxhx
 McSDgVSc6ekWf6zvwZZErsjqWwAsWOQE8K0zGmlFdNqaGLBXL6nKK0zkANARGeAAUj8D
 ChgVxEK1yOF8i89HiZNYlTvJfT/JVRcWlz+/PBM8v4S7cWrEzKbeDWwPR0XTgz6sC5iB
 10UAdvwXcqiSJa1NVFqVXSjS8vKnPBJ73PctiCSlpb+Ekmq0m+X/OJrOBal7K7VeW5Jt
 z9AQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGJfuxe20wVQtZgyFy77CXl36+e8pe2F6dkFzMI72WmZBU0g8H78SDlOKtzqNV4PCyCXXRF0vr3uMY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHyYj6vJo+ZCqEwVBzyN1Ux54lDIF+Yrt/2HEnoGphvAs0DSS9u
 P2WT+e3f6A2j1MebSrBkAHcztH/rgKhjJHDiXJJ/UlfDBxGq/6L4ufbd
X-Gm-Gg: AZFdTZddKnUWAOtk+uwb3aShyks/RWI/dE/5Pw4UlaeMWsQmFB7c9uOM8zILMHBt0/i
 Gzkqk6XqUw1GIkin8IDvGiNF2rpf35hQtavw7E6C36duWGVF9FkPLceF+he///HIh/ViXpGP8pz
 IlDglEKajTNHwtQHnldArn1K5cJCSKDHbaV65tCHBziBdMqhgLKoqwafAPq4KT99NbyLy+1LPFG
 RraopPALoW5Em8yfi/zb17GO4ejBPs0hLjQ6U1OBnwsw48InCM/SSjdGIvwGfZCxIEKvI2X4mtC
 FFwcPMmAJNItzIItZE3nvDcTcZf36nPNGuI2zCaE3oy0s60sIqA2dekbIsqekrrGmLNioxIBAHg
 ydig1TUOxdn7BFx5esdfb0kbWHevC+kOH3ItP8OSt4tNc80SQs08tmiQ28LN4b0tHvQeJ1HvDMR
 LTQmuZcGKMartmdbDB+Zk7kDiY3HmIBXhMhtSPYE2g/4jt3v/OS6BCWN2eyhdw4hx5MpwQNVwSR
 THGXbhBX9mgphStQZK2QxX9i0o4KYVMRIVmsQKUkPhca9s2UWVduKJoqzumluNTNothrPJqC7PM
 M/+EBsAuxxAWiuhJD4W/ZDejFkHmjRjKsNgdQqWUJpAZXpzAFYrvjg6qyJJ/dRruLHg6W1rvR+n
 RTvPG4vPKZq655ZQ=
X-Received: by 2002:a05:6000:61e:b0:48a:f0cd:8712 with SMTP id
 ffacd0b85a97d-4e55bcf1e66mr17239186f8f.50.1797343646373; 
 Tue, 15 Dec 2026 06:07:26 -0800 (PST)
Received: from smtpclient.apple ([87.201.31.233])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95e8f5815sm3768887f8f.24.2026.12.15.06.07.24
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Tue, 15 Dec 2026 06:07:26 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 3/4] drm/nouveau: add a separate lock class for internal
 drm client.
From: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
In-Reply-To: <20261215-nouveau-no-wake-v1-3-f498cc90a688@redhat.com>
Date: Tue, 15 Dec 2026 18:07:13 +0400
Cc: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>,
 David Airlie <airlied@gmail.com>, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <18308291-D3E0-473E-8329-4273EC230D76@gmail.com>
References: <20261215-nouveau-no-wake-v1-0-f498cc90a688@redhat.com>
 <20261215-nouveau-no-wake-v1-3-f498cc90a688@redhat.com>
To: Dave Airlie <airlied@redhat.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This makes sense to me.

Reviewed-by: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>

> On 15 Dec 2026, at 10:13=E2=80=AFAM, Dave Airlie <airlied@redhat.com> =
wrote:
>=20
> The internal drm client needs to take locks in an order that
> normal userspace clients will never do, this is due to drm client
> being responsible for handling the copy engine channel used for
> eviction.
>=20
> Signed-off-by: Dave Airlie <airlied@redhat.com>
> ---
> drivers/gpu/drm/nouveau/nouveau_drm.c | 11 +++++++++++
> 1 file changed, 11 insertions(+)
>=20
> diff --git a/drivers/gpu/drm/nouveau/nouveau_drm.c =
b/drivers/gpu/drm/nouveau/nouveau_drm.c
> index 30311688618c..8580964c95cf 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_drm.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_drm.c
> @@ -632,6 +632,8 @@ nouveau_drm_device_fini(struct nouveau_drm *drm)
> mutex_destroy(&drm->clients_lock);
> }
>=20
> +static struct lock_class_key drm_client_mutex_class;
> +
> static int
> nouveau_drm_device_init(struct nouveau_drm *drm)
> {
> @@ -646,6 +648,15 @@ nouveau_drm_device_init(struct nouveau_drm *drm)
> ret =3D nouveau_cli_init(drm, "DRM", &drm->client);
> if (ret)
> goto fail_wq;
> + /*
> + * The mutex of the built-in "DRM" client serialises pushes on the
> + * shared accel channel and is acquired from arbitrary contexts,
> + * e.g. from TTM moves while holding a GEM object's reservation.
> + * Give it a lockdep class of its own so it isn't conflated with
> + * the per-file client mutexes initialised by the same call site,
> + * which are only ever held as the outermost lock of an ioctl.
> + */
> + lockdep_set_class(&drm->client.mutex, &drm_client_mutex_class);
>=20
> INIT_LIST_HEAD(&drm->clients);
> mutex_init(&drm->clients_lock);
>=20
> --=20
> 2.56.1
>=20
>=20


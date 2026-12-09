Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4840606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 22:55:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FRqgRV1b
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 08D0310EC52;
	Wed,  9 Dec 2026 22:55:08 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 46DF910EC52;
 Wed,  9 Dec 2026 22:55:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2800C4341B;
 Wed,  9 Dec 2026 22:55:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE7941F0092B;
 Wed,  9 Dec 2026 22:55:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796856902;
 bh=av8nFGRbWPalGv4tnj8vZOcz+QRwWdh4OPSlP8a+uwg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=FRqgRV1bAppe8S/VxRla0nVrJxQ6W1m3L/bxG5SmhcXESH4LqTJ8k26tcjQ9Bhlp5
 GYmO+ak1KvC9LjQpIeCsfituVEmlT6IpiefGFUQNJ4JFuQZQdHZEqn6/6GZ+e0Ecu6
 6A+nRj5W2tfRl5/9V7jsQFXRC6YrHk3FZ9Z8roO0HAaPslSZjUNxNRS+C7e42ecpLG
 ep/RxiMOXTfeSJ0OWtJSVc4TISmJRTlgui6ojCxN2nbGy8M6nTcmSrvHMEJ8GGzi5p
 YJ7pPiiDJ9ka4x5DAykkdLaJDlxJr9WwWGd8FbY3iNgvineuITyxfwSbiUHigK+FNU
 vSwPu+ArTBoWA==
Message-ID: <sashiko-outbox-259830@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] drm/xe/tests: Check the workaround names
To: "Rodrigo Vivi" <rodrigo.vivi@intel.com>, intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <d771e3cc92e5eb5f2d55af2053a8270a377bf7b5.1796855765.git.rodrigo.vivi@intel.com>
References: <cover.1796855765.git.rodrigo.vivi@intel.com>
 <d771e3cc92e5eb5f2d55af2053a8270a377bf7b5.1796855765.git.rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 22:55:01 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] drm/xe/tests: check_wa_name() parser is more permissive than
  add_ids()
- [Low] drm/xe/tests: check_wa_name() silently passes on NULL workaround
  name
- [Low] drm/xe: guard engine_was/lrc_was extern decls with CONFIG_KUNIT
--

commit c9e0701d05f215a417dec0ff8bdf269680cf2d76
Author: Rodrigo Vivi <rodrigo.vivi@intel.com>

drm/xe/tests: Check the workaround names

This commit exports the engine_was and lrc_was tables to KUnit and adds
KUnit test cases to verify that workaround table names parse as numeric
IDs or match a list of known exceptions.

> diff --git a/drivers/gpu/drm/xe/tests/xe_rtp_tables_test.c b/drivers/gpu/=
drm/xe/tests/xe_rtp_tables_test.c
> index 7e2fc39ac62cd..46ec4595159be 100644
> --- a/drivers/gpu/drm/xe/tests/xe_rtp_tables_test.c
> +++ b/drivers/gpu/drm/xe/tests/xe_rtp_tables_test.c
> @@ -94,6 +94,53 @@ static void xe_rtp_table_missing_upper_bound_test(stru=
ct kunit *test)
[ ... ]
> +static void check_wa_name(struct kunit *test, const char *name)
> +{
> +	char *s, *tok;
> +	u64 id;
> +
> +	if (!name)
> +		return;

[Severity: Low]
Should check_wa_name() fail when entry->name is NULL?

Omitting XE_RTP_NAME() on a table entry compiles with a NULL name, and
add_ids() in xe_wa.c skips NULL names, so an unnamed workaround would
silently go missing from DRM_XE_DEVICE_QUERY_WORKAROUNDS while still
passing this test.  KUNIT_ASSERT_NOT_NULL(test, name) would catch it.

> +
> +	s =3D kunit_kstrdup(test, name, GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, s);
> +
> +	while ((tok =3D strsep(&s, ","))) {
> +		tok =3D strim(tok);
> +		KUNIT_EXPECT_TRUE_MSG(test, !kstrtou64(tok, 10, &id) ||
> +				      match_string(names_without_id,
> +						   ARRAY_SIZE(names_without_id), tok) >=3D 0,
> +				      "\"%s\" is not a workaround id", tok);
> +	}

[Severity: Low]
Can check_wa_name() accept malformed workaround names that add_ids()
silently drops?

drivers/gpu/drm/xe/xe_wa.c:add_ids() {
	...
	for (; name && *name; name +=3D strcspn(name, ",")) {
		name +=3D strspn(name, ", ");
		if (sscanf(name, "%llu%n", &id, &len) !=3D 1 ||
		    (name[len] && name[len] !=3D ','))
			continue;
	...
}

Because strim() strips trailing whitespace, a name like
"14012345 , 16012345" passes kstrtou64(), whereas add_ids() sees
name[len] =3D=3D ' ' and skips the ID.  kstrtou64() also accepts a leading
'+' that kernel sscanf() with %llu rejects.

Sharing a parsing helper with add_ids() would keep both in sync.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_wa.h b/drivers/gpu/drm/xe/xe_wa.h
> index 1ab96c69cf72c..58d0345e18c7a 100644
> --- a/drivers/gpu/drm/xe/xe_wa.h
> +++ b/drivers/gpu/drm/xe/xe_wa.h
> @@ -28,6 +28,8 @@ int xe_wa_init_ids(struct xe_device *xe);
> =20
>  #if IS_ENABLED(CONFIG_DRM_XE_KUNIT_TEST)
>  extern const struct xe_rtp_table_sr gt_was;
> +extern const struct xe_rtp_table_sr engine_was;
> +extern const struct xe_rtp_table_sr lrc_was;
>  extern __maybe_unused const struct xe_rtp_table oob_was;
>  extern __maybe_unused const struct xe_rtp_table device_oob_was;
>  #endif

[Severity: Low]
Will guarding these extern declarations with CONFIG_DRM_XE_KUNIT_TEST
trigger sparse warnings?

In xe_wa.c, engine_was and lrc_was use VISIBLE_IF_KUNIT, giving them
external linkage whenever CONFIG_KUNIT is enabled.  With CONFIG_KUNIT=3Dy
or m and CONFIG_DRM_XE_KUNIT_TEST=3Dn, sparse (make C=3D1) warns that both
symbols are undeclared; using IS_ENABLED(CONFIG_KUNIT) fixes this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796855765.gi=
t.rodrigo.vivi@intel.com?part=3D3
